"
Adapts PopoverPresenterTouchBarRudesheim as an NSPopoverTouchBarItem. The child presenter becomes the Touch Bar of the popover: a left-to-right box layout gives one item per presenter, a single control gives one item. It is built together with the item, and again when the child is replaced.

Opening by a tap and closing by the close button happen inside AppKit, so no code of the presenter runs. A popover inside the content signals NestedPopoverErrorTouchBarRudesheim.
"
Class {
	#name : 'PopoverAdapterTouchBarRudesheim',
	#superclass : 'AbstractAdapterTouchBarRudesheim',
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
PopoverAdapterTouchBarRudesheim class >> adaptingName [
	^ #TouchBarPopoverAdapter.
]

{ #category : 'building' }
PopoverAdapterTouchBarRudesheim >> buildContentTouchBar [
	|
		widget
	|

	widget := self presenter presenter build.
	widget ensureShowableInPopover.
	^ widget asTouchBar.
]

{ #category : 'building' }
PopoverAdapterTouchBarRudesheim >> buildWidget [
	|
		identifier
		item
	|

	identifier := self bridge newIdentifier.

	item :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSPopoverTouchBarItem'
	) alloc
		initWithIdentifier:	identifier.

	item
		setCollapsedRepresentationLabel:	self presenter label asString;
		setPopoverTouchBar:	self buildContentTouchBar.

	self presenter
		whenLabelChangedDo:
		[ :aLabelString |
			item
				setCollapsedRepresentationLabel:	aLabelString asString.
		].

	self presenter
		whenPresenterChangedDo:
		[
			item
				setPopoverTouchBar:	self buildContentTouchBar.
		].

	^ Rudesheim TouchBar PopoverWidget
		identifier:	identifier
		item:	item.
]

{ #category : 'spec protocol' }
PopoverAdapterTouchBarRudesheim >> dismiss [
	self widget item
		dismissPopover:	nil.
]

{ #category : 'spec protocol' }
PopoverAdapterTouchBarRudesheim >> enabled: anEnabledBoolean [
	self widget item collapsedRepresentation
		setEnabled:	anEnabledBoolean.
]

{ #category : 'spec protocol' }
PopoverAdapterTouchBarRudesheim >> popup [
	self widget item
		showPopover:	nil.
]
