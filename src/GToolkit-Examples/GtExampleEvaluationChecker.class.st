Class {
	#name : #GtExampleEvaluationChecker,
	#superclass : #Object,
	#classInstVars : [
		'current'
	],
	#category : #'GToolkit-Examples-Runtime'
}

{ #category : #private }
GtExampleEvaluationChecker class >> availableCheckers [
	| availablePragmas availableCheckers |
	availablePragmas := Pragma allNamed: #gtExampleEvaluationChecker in: self class.
	availableCheckers := availablePragmas
			collect: [ :eachPragma | 
				[ eachPragma methodClass instanceSide perform: eachPragma methodSelector ]
					on: Error
					do: [ :anException | 
						GtExampleExceptionReporter
							reportCatchedException: anException
							named: ('Available evaluation checker in {1}>>#{2}'
									format: {eachPragma methodClass.
											eachPragma methodSelector}).
						anException return: nil ] ].

	availableCheckers := availableCheckers
			select: [ :eachAvailableChecker | eachAvailableChecker isNotNil ].

	availableCheckers
		sort: [ :a :b | 
			[ a priority < b priority ]
				on: Error
				do: [ :anException | 
					GtExampleExceptionReporter
						reportCatchedException: anException
						named: ('Cannot compare {1} < {2}'
								format: {a.
										b}).
					anException return: true ] ].

	^ availableCheckers
]

{ #category : #checkers }
GtExampleEvaluationChecker class >> basicChecker [
	<gtExampleEvaluationChecker>
	^ GtExampleEvaluationAvailableChecker new
		priority: 100;
		creator: [ self new ]
]

{ #category : #checking }
GtExampleEvaluationChecker class >> checkDuring: aBlock [
	"Return a result of aBlock evaluation."

	^ self current checkDuring: aBlock
]

{ #category : #cleanup }
GtExampleEvaluationChecker class >> cleanCurrent [
	current := nil
]

{ #category : #cleanup }
GtExampleEvaluationChecker class >> cleanUp: aggressive [
	aggressive ifTrue: [ self cleanCurrent ]
]

{ #category : #accessing }
GtExampleEvaluationChecker class >> current [
	^ current ifNil: [ current := self pickChecker ]
]

{ #category : #private }
GtExampleEvaluationChecker class >> pickChecker [
	self availableCheckers
		ifNotEmpty: [ :aCollection | 
			aCollection
				do: [ :eachAvailableChecker | 
					| aChecker |
					aChecker := [ eachAvailableChecker create ]
							on: Error
							do: [ :anException | 
								GtExampleExceptionReporter
									reportCatchedException: anException
									named: ('Cannot create checker of {1}' format: {eachAvailableChecker}).
								anException return: nil ].

					(aChecker isNotNil and: [ aChecker respondsTo: #checkDuring: ])
						ifTrue: [ ^ aChecker ] ] ].

	^ self new
]
