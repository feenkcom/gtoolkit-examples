Extension { #name : #GtExampleResultFailureValue }

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleResultFailureValue >> color [

	^ BlTheme default status failureBackgroundColor
]

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleResultFailureValue >> statusIconColor [
	^ BlTheme default status failureBorderColor
]
