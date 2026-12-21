"
I load {{gtPackage:GToolkit-Examples-Zinc}}, the Zinc based server and client examples that used to live in {{gtPackage:GToolkit-Examples}}. They are separate so that the examples engine does not depend on Zinc.
"
Class {
	#name : #BaselineOfGToolkitExamplesZinc,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesZinc
}

{ #category : #baseline }
BaselineOfGToolkitExamplesZinc >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'GToolkitExamplesEngine'
				with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: 'GToolkit-Examples-Zinc'
				with: [ spec requires: #('GToolkitExamplesEngine') ] ]
]
