Extension { #name : #GtExampleReturnPragmas }

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtExamplesMissingReturnPragmaFor: aView [
	<gtView>
	self allGtExamplesWithoutReturnPragmas ifEmpty: [ ^ aView empty ].
	^ aView columnedList
		title: 'Examples missing return:';
		priority: 30;
		items: [ self allGtExamplesWithoutReturnPragmas ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Value' text: [ :each | each gtDisplayString ];
		actionButtonIcon: BrGlamorousVectorIcons repair
			tooltip: 'Add return: pragmas'
			action: [ :aButton :aTab | aButton phlow spawnObject: self addReturnPragmasRefactoring ];
		actionUpdateButton
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtExamplesWithReturnPragmaFor: aView [
	<gtView>
	self allGtExamplesWithReturnPragmas ifEmpty: [ ^ aView empty ].
	^ aView columnedList
		title: 'Examples with return:';
		priority: 35;
		items: [ self allGtExamplesWithReturnPragmas ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Value' text: [ :each | each gtDisplayString ];
		column: 'Return:' text: [ :each | each returnPragmaClass ];
		actionButtonIcon: BrGlamorousVectorIcons repair
			tooltip: 'Check return: pragmas'
			action: [ :aButton :aTab | aButton phlow spawnObject: self checkReturnPragmasRefactoring ];
		actionUpdateButton
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas class >> gtInstanceButtonFor: anAction [
	<gtClassAction>
	^ anAction button
		tooltip: 'Inspect return pragmas';
		priority: 10;
		icon: BrGlamorousVectorIcons playinspect;
		action: [ :aButton | aButton phlow spawnObject: self new]
]
