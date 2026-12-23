Extension { #name : #GtExampleResultErrorValue }

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleResultErrorValue >> color [

	^ BlTheme default status errorBackgroundColor
]

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleResultErrorValue >> statusIconColor [
	^ BlTheme default status errorBorderColor
]
