Extension { #name : #TGtExampleResultValue }

{ #category : #'*GToolkit-Examples-Extensions' }
TGtExampleResultValue >> color [

	"Return a color that represents a result value, e.g., green, yellow, or red color"

	^ Color fromHexString: #f0f0f0
]

{ #category : #'*GToolkit-Examples-Extensions' }
TGtExampleResultValue >> statusIconColor [
	^ BlTheme default status notExecutedBackgroundColor
]
