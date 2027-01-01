"
The widget of a scrollable layout: one item whose view scrolls the NSStackView holding the views of the children.
"
Class {
	#name : 'ScrollableWidgetTouchBarRudesheim',
	#superclass : 'WidgetTouchBarRudesheim',
	#instVars : [
		'stackView'
	],
	#category : 'Rudesheim-TouchBar-Private-Widget',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Widget'
}

{ #category : 'instance creation' }
ScrollableWidgetTouchBarRudesheim class >> identifier: anIdentifierString
item: anItemObjectObjectiveCRudesheim
stackView: aStackViewObjectObjectiveCRudesheim [
	^
	(
		self
			identifier:	anIdentifierString
			item:	anItemObjectObjectiveCRudesheim
	)
		stackView:	aStackViewObjectObjectiveCRudesheim;
		yourself.
]

{ #category : 'building' }
ScrollableWidgetTouchBarRudesheim >> add: aWidgetWidgetTouchBarRudesheim [
	aWidgetWidgetTouchBarRudesheim
		addViewsTo:	self stackView.
]

{ #category : 'accessing' }
ScrollableWidgetTouchBarRudesheim >> stackView [
	^ stackView.
]

{ #category : 'accessing' }
ScrollableWidgetTouchBarRudesheim >> stackView: aStackViewObjectObjectiveCRudesheim [
	stackView := aStackViewObjectObjectiveCRudesheim assertNotNilRudesheim.
]
