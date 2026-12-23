Extension { #name : #GtExampleFactory }

{ #category : #'*GToolkit-Examples-Extensions' }
GtExampleFactory >> gtExamplesFor: aView [
	<gtView>
	^ aView columnedList
		title: 'Examples';
		items: [ self gtExamplesContained ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Example' text: [ :each | each gtDisplayString ]
]
