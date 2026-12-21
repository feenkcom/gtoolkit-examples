"
I test the STON encoding of {{gtClass:GtExampleResult}} and {{gtClass:GtExampleWithResult}} examples, which Lepiter uses through their `leJsonV4AttributeMapping`.
"
Class {
	#name : #GtExampleResultStonExamples,
	#superclass : #Object,
	#category : #'GToolkit-Examples-STON'
}

{ #category : #examples }
GtExampleResultStonExamples >> resultDecodesExample [
	<gtExample>
	<return: #GtExampleResult>
	| aResult |
	aResult := GtExampleResult new.
	aResult exampleSton: '42'.
	self assert: aResult example equals: 42.
	^ aResult
]

{ #category : #examples }
GtExampleResultStonExamples >> resultEncodesExample [
	<gtExample>
	<return: #GtExampleResult>
	| aResult |
	aResult := GtExampleResult new example: 42.
	self assert: aResult exampleSton equals: '42'.
	^ aResult
]

{ #category : #examples }
GtExampleResultStonExamples >> resultSerializedByLepiterMapping [
	<gtExample>
	<return: #Array>
	| aMapping |
	aMapping := GtExampleResult leJsonV4AttributeMapping.
	self assert: (aMapping anySatisfy: [ :each | each key = #exampleSton ]).
	self
		assert: (GtExampleWithResult leJsonV4AttributeMapping
				anySatisfy: [ :each | each key = #exampleSton ]).
	^ aMapping
]

{ #category : #examples }
GtExampleResultStonExamples >> withResultDecodesExample [
	<gtExample>
	<return: #GtExampleWithResult>
	| aResult |
	aResult := GtExampleWithResult new.
	aResult exampleSton: '42'.
	self assert: aResult example equals: 42.
	^ aResult
]

{ #category : #examples }
GtExampleResultStonExamples >> withResultEncodesExample [
	<gtExample>
	<return: #GtExampleWithResult>
	| aResult |
	aResult := GtExampleWithResult new example: 42.
	self assert: aResult exampleSton equals: '42'.
	^ aResult
]

{ #category : #examples }
GtExampleResultStonExamples >> withResultKeepsUndecodableString [
	<gtExample>
	<return: #GtExampleWithResult>
	| aResult aString |
	aString := 'Foo{'.
	aResult := GtExampleWithResult new.
	aResult exampleSton: aString.
	self assert: aResult example equals: aString.
	^ aResult
]
