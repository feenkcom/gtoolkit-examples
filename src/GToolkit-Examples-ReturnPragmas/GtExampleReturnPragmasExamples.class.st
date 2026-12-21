"
I exemplify {{gtClass:GtExampleReturnPragmas}}, which was moved out of `GToolkit-Examples` so that the examples engine does not depend on Iceberg.
"
Class {
	#name : #GtExampleReturnPragmasExamples,
	#superclass : #Object,
	#traits : 'TGtExampleAssertable',
	#classTraits : 'TGtExampleAssertable classTrait',
	#category : #'GToolkit-Examples-ReturnPragmas'
}

{ #category : #examples }
GtExampleReturnPragmasExamples >> defaultPackagesOfLoadedRepositories [
	<gtExample>
	<return: #GtExampleReturnPragmas>
	| browser hasLoadedPackages |
	browser := GtExampleReturnPragmas new.
	hasLoadedPackages := (IceRepository registry flatCollect: #packages)
			anySatisfy: #isLoaded.
	hasLoadedPackages
		ifTrue: [ self assert: browser packages notEmpty ]
		ifFalse: [ self should: [ browser packages ] raise: AssertionFailure ].
	^ browser
]

{ #category : #examples }
GtExampleReturnPragmasExamples >> examplesWithReturnPragmas [
	<gtExample>
	<return: #GtExampleReturnPragmas>
	| browser |
	browser := self forClassesFindsExamples.
	self assert: browser allGtExamplesWithoutReturnPragmas isEmpty.
	self assert: browser allGtExamplesWithReturnPragmas size equals: 3.
	^ browser
]

{ #category : #examples }
GtExampleReturnPragmasExamples >> forClassesFindsExamples [
	<gtExample>
	<return: #GtExampleReturnPragmas>
	| browser |
	browser := GtExampleReturnPragmas forClasses: {GtExampleReturnPragmasExamples}.
	self assert: browser isForClasses.
	self assert: browser gtExampleMethods size equals: 3.
	^ browser
]
