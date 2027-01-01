Class {
	#name : 'PopoverAdapterTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#traits : 'TMacTestTouchBarRudesheimTest',
	#classTraits : 'TMacTestTouchBarRudesheimTest classTrait',
	#category : 'Rudesheim-TouchBar-Private-Tests-Adapter',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Adapter'
}

{ #category : 'building' }
PopoverAdapterTouchBarRudesheimTest >> itemsOfPopover: anItemObjectObjectiveCRudesheim [
	|
		touchBar
		identifiers
	|

	touchBar := anItemObjectObjectiveCRudesheim popoverTouchBar.
	identifiers := touchBar defaultItemIdentifiers.

	^
	(
		1
			to:	identifiers count
	)
		collect:
		[ :anIndexInteger |
			touchBar
				itemForIdentifier:
				(
					identifiers
						objectAtIndex:	anIndexInteger - 1
				).
		].
]

{ #category : 'building' }
PopoverAdapterTouchBarRudesheimTest >> newDemoPopoverPresenter [
	|
		application
	|

	application := SpApplication new.

	application
		useBackend:	#TouchBar.

	^ Rudesheim TouchBar Presenter Popover Demo
		newApplication:	application.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testButtonInThePopoverRunsItsAction [
	|
		presenter
		widget
	|

	presenter := self newDemoPopoverPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	(
		self
			itemsOfPopover:	widget children first item
	) first view
		performClick:	nil.

	self
		assert:	presenter contentPresenter actionCount
		equals:	1.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testButtonIsBuiltAsAPopoverItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPopoverPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	self
		assert:	widget children size
		equals:	1.

	self
		assert:	widget children first item class objectiveCClassName
		equals:	'NSPopoverTouchBarItem'.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testContentBecomesThePopoverTouchBar [
	|
		presenter
		widget
		items
	|

	presenter := self newDemoPopoverPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	items :=
		self
			itemsOfPopover:	widget children first item.

	self
		assert:
		(
			items
				collect:
				[ :each |
					each class objectiveCClassName.
				]
		) asArray
		equals:	#( 'NSButtonTouchBarItem' 'NSSliderTouchBarItem' ).
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testContentCanDismissAndPopUpThroughItsOwner [
	|
		presenter
	|

	presenter := self newDemoPopoverPresenter.

	presenter
		buildWithLayout:	presenter defaultLayout.

	presenter popover popup.
	presenter contentPresenter owner dismiss.

	self
		assert:	presenter contentPresenter owner
		identicalTo:	presenter popover.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testContentIsOwnedByTheButton [
	|
		presenter
	|

	presenter := self newDemoPopoverPresenter.

	presenter
		buildWithLayout:	presenter defaultLayout.

	self
		assert:	presenter contentPresenter owner
		identicalTo:	presenter popover.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testContentMayBeASingleControl [
	|
		presenter
		widget
	|

	presenter := self newDemoPopoverPresenter.

	presenter popover
		presenter:
		(
			presenter newSlider
				min:	0;
				max:	10;
				value:	5;
				yourself
		).

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	self
		assert:
		(
			self
				itemsOfPopover:	widget children first item
		) first class objectiveCClassName
		equals:	'NSSliderTouchBarItem'.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testDisablingTheButtonDisablesTheCollapsedItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPopoverPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	presenter popover
		enabled:	false.

	self
		deny:	widget children first item collapsedRepresentation isEnabled.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testLabelIsShownOnTheCollapsedItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPopoverPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	self
		assert:	widget children first item collapsedRepresentationLabel UTF8String
		equals:	'More'.

	presenter popover
		label:	'Less'.

	self
		assert:	widget children first item collapsedRepresentationLabel UTF8String
		equals:	'Less'.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testNewPresenterReplacesThePopoverTouchBar [
	|
		presenter
		widget
	|

	presenter := self newDemoPopoverPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	presenter popover
		presenter:
		(
			presenter newSlider
				min:	0;
				max:	10;
				value:	5;
				yourself
		).

	self
		assert:
		(
			self
				itemsOfPopover:	widget children first item
		) size
		equals:	1.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testNilLabelIsRejected [
	self
		should:
		[
			self newDemoPopoverPresenter popover
				label:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
PopoverAdapterTouchBarRudesheimTest >> testPopoverInsideAPopoverIsRejected [
	|
		presenter
	|

	presenter := self newDemoPopoverPresenter.

	presenter popover
		presenter:
		(
			presenter
				instantiate:	Rudesheim TouchBar Presenter Popover Demo
		).

	self
		should:
		[
			presenter
				buildWithLayout:	presenter defaultLayout.
		]
		raise:	Rudesheim TouchBar Error NestedPopover.
]
