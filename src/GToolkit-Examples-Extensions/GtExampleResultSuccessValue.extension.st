Extension { #name : #GtExampleResultSuccessValue }

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleResultSuccessValue >> color [

	^ BlTheme default status successBackgroundColor
]

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleResultSuccessValue >> statusIconColor [
	^ BlTheme default status successBorderColor
]
