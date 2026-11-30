Extension { #name : #ExecutionEnvironment }

{ #category : #'*GToolkit-Examples' }
ExecutionEnvironment >> findService: aServiceClass ifPresent: aPresentBlock ifAbsent: anAbsentBlock [
	^ anAbsentBlock value
]

{ #category : #'*GToolkit-Examples-Core' }
ExecutionEnvironment >> runExampleEvaluator: anExampleEvaluator [

	self subclassResponsibility
]

{ #category : #'*GToolkit-Examples-Core' }
ExecutionEnvironment >> runUnmanagedExampleEvaluator: anExampleEvaluator [

	self subclassResponsibility
]
