Class {
	#name : #BaselineOfGToolkitExamplesCommandLine,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitExamplesCommandLine
}

{ #category : #baseline }
BaselineOfGToolkitExamplesCommandLine >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Beacon' with: [
				spec repository: 'github://feenkcom/beacon-st:v0.5.129/src' ].
		spec
			baseline: 'GToolkitExamplesEngine' with: [
				spec repository: 'github://feenkcom/gtoolkit-examples:v0.8.157/src' ].

		spec package: 'GToolkit-Examples-CommandLine' with: [
			spec requires: #(#Beacon #GToolkitExamplesEngine) ].
	]
]
