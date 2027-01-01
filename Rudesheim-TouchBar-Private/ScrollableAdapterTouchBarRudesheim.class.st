"
Adapts SpScrollableLayout as one NSCustomTouchBarItem with an NSScrollView: the views of its child stand side by side and are scrolled with a finger. The child is a left-to-right box layout, or a presenter with such a layout or a single control. The item takes the width of the child up to #maximumWidth and scrolls the rest. Without that limit a Touch Bar gives the item all the width it asks for and cuts off what does not fit.

Sizes are set with Auto Layout constraints, as the Objective-C bridge does not pass structures.
"
Class {
	#name : 'ScrollableAdapterTouchBarRudesheim',
	#superclass : 'AbstractAdapterTouchBarRudesheim',
	#instVars : [
		'layout'
	],
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
ScrollableAdapterTouchBarRudesheim class >> adaptingName [
	^ #ScrollableAdapter.
]

{ #category : 'accessing' }
ScrollableAdapterTouchBarRudesheim class >> maximumWidth [
	"In points. This fits a popover beside the Control Strip."
	^ 620.0.
]

{ #category : 'accessing' }
ScrollableAdapterTouchBarRudesheim >> adapter [
	"Spec2 asks every adapter for its adapter and accepts nil from a layout."
	^ nil.
]

{ #category : 'layout' }
ScrollableAdapterTouchBarRudesheim >> add: aPresenterOrAdapterObject
constraints: aConstraintsObject [
	|
		child
	|

	child :=
		aPresenterOrAdapterObject
			scrolledWidgetTouchBarRudesheimOwnedBy:	self model
			selector:	aConstraintsObject spec.

	self widget
		add:	child.

	^ child.
]

{ #category : 'factory' }
ScrollableAdapterTouchBarRudesheim >> buildWidget [
	|
		identifier
		item
		scrollView
		stackView
		preferredWidth
	|

	identifier := self bridge newIdentifier.

	item :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSCustomTouchBarItem'
	) alloc
		initWithIdentifier:	identifier.

	scrollView :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSScrollView'
	) alloc init.

	stackView :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSStackView'
	) alloc init.

	scrollView
		setTranslatesAutoresizingMaskIntoConstraints:	false.

	stackView
		setTranslatesAutoresizingMaskIntoConstraints:	false.

	scrollView
		setDrawsBackground:	false;
		setDocumentView:	stackView.

	(
		stackView leadingAnchor
			constraintEqualToAnchor:	scrollView contentView leadingAnchor
	)
		setActive:	true.

	(
		stackView topAnchor
			constraintEqualToAnchor:	scrollView contentView topAnchor
	)
		setActive:	true.

	(
		stackView bottomAnchor
			constraintEqualToAnchor:	scrollView contentView bottomAnchor
	)
		setActive:	true.

	(
		scrollView widthAnchor
			constraintLessThanOrEqualToConstant:	self class maximumWidth
	)
		setActive:	true.

	"A scroll view has no width of its own. It asks for that of its content: above 500, at which AppKit shrinks a view to nothing, and below 750, at which it would narrow the buttons instead."
	preferredWidth :=
		scrollView widthAnchor
			constraintEqualToAnchor:	stackView widthAnchor.

	preferredWidth
		setPriority:	510.0;
		setActive:	true.

	item
		setView:	scrollView.

	^ Rudesheim TouchBar ScrollableWidget
		identifier:	identifier
		item:	item
		stackView:	stackView.
]

{ #category : 'building' }
ScrollableAdapterTouchBarRudesheim >> buildWithLayout: aSpecLayoutObject [
	^ self widget.
]

{ #category : 'building' }
ScrollableAdapterTouchBarRudesheim >> buildWithSelector: aSelectorSymbol [
	^ self widget.
]

{ #category : 'testing' }
ScrollableAdapterTouchBarRudesheim >> isSpLayout [
	^ true.
]

{ #category : 'accessing' }
ScrollableAdapterTouchBarRudesheim >> layout [
	^ layout.
]

{ #category : 'protocol' }
ScrollableAdapterTouchBarRudesheim >> layout: aLayoutSpScrollableLayout [
	layout := aLayoutSpScrollableLayout assertNotNilRudesheim.
]
