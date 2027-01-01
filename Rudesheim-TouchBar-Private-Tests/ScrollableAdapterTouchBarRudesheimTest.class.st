Class {
	#name : 'ScrollableAdapterTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#traits : 'TMacTestTouchBarRudesheimTest',
	#classTraits : 'TMacTestTouchBarRudesheimTest classTrait',
	#category : 'Rudesheim-TouchBar-Private-Tests-Adapter',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
ScrollableAdapterTouchBarRudesheimTest >> containerOf: aViewObjectObjectiveCRudesheim [
	"A view as free to widen as an item of a Touch Bar."
	|
		container
	|

	container :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSView'
	) alloc init.

	container
		setTranslatesAutoresizingMaskIntoConstraints:	false;
		addSubview:	aViewObjectObjectiveCRudesheim.

	#(
		leadingAnchor
		trailingAnchor
		topAnchor
		bottomAnchor
	)
		do:
		[ :each |
			(
				(
					aViewObjectObjectiveCRudesheim
						perform:	each
				)
					constraintEqualToAnchor:
					(
						container
							perform:	each
					)
			)
				setActive:	true.
		].

	container layoutSubtreeIfNeeded.
	^ container.
]

{ #category : 'building' }
ScrollableAdapterTouchBarRudesheimTest >> scrolledButtonsOf: aDemoPresenterTouchBarRudesheim [
	^ SpScrollableLayout
		with:
		(
			SpBoxLayout newLeftToRight
				add:	aDemoPresenterTouchBarRudesheim button;
				add:	aDemoPresenterTouchBarRudesheim slider;
				yourself
		).
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testChildrenAreScrolledInLayoutOrder [
	|
		presenter
		widget
		views
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:
			(
				self
					scrolledButtonsOf:	presenter
			).

	views :=
		self
			viewsOfScrollItem:	widget item.

	self
		assert:	views size
		equals:	2.

	self
		assert:	views first title UTF8String
		equals:	'Hello'.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testLongRowIsNarrowerThanItsContent [
	"A Touch Bar gives an item the width it asks for and cuts off the rest, so the item must not ask for all of a long row."
	|
		presenter
		box
		widget
		container
	|

	presenter := self newDemoPresenter.
	box := SpBoxLayout newLeftToRight.

	30
		timesRepeat:
		[
			box
				add:
				(
					presenter newButton
						label:	'Button';
						yourself
				).
		].

	widget :=
		presenter
			buildWithLayout:
			(
				SpScrollableLayout
					with:	box
			).

	container :=
		self
			containerOf:	widget item view.

	self
		assert:
		(
			self
				widthOf:	widget item view
		)
		equals:	Rudesheim TouchBar ScrollableAdapter maximumWidth.

	self
		assert:
		(
			self
				widthOf:	widget item view documentView
		) > Rudesheim TouchBar ScrollableAdapter maximumWidth.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testNilLayoutIsRejected [
	self
		should:
		[
			Rudesheim TouchBar ScrollableAdapter new
				layout:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testPopoverCannotBeScrolled [
	|
		presenter
	|

	presenter := self newDemoPresenter.

	presenter :=
		Rudesheim TouchBar Presenter Popover Demo
			newApplication:	presenter application.

	self
		should:
		[
			presenter
				buildWithLayout:
				(
					SpScrollableLayout
						with:
						(
							SpBoxLayout newLeftToRight
								add:	presenter popover;
								yourself
						)
				).
		]
		raise:	Rudesheim TouchBar Error ScrolledPopover.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testScrollableContentOfAPopover [
	|
		presenter
		widget
		touchBar
	|

	presenter := self newDemoPresenter.

	presenter :=
		Rudesheim TouchBar Presenter Popover Demo
			newApplication:	presenter application.

	presenter contentPresenter
		layout:
		(
			self
				scrolledButtonsOf:	presenter contentPresenter
		).

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	touchBar := widget children first item popoverTouchBar.

	self
		assert:	touchBar defaultItemIdentifiers count
		equals:	1.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testScrollableLayoutCanBeTheWholeBar [
	|
		presenter
	|

	presenter := self newDemoPresenter.

	presenter
		layout:
		(
			self
				scrolledButtonsOf:	presenter
		).

	presenter
		installedWidget:
		(
			presenter
				buildWithLayout:	presenter layout
		).

	presenter installedWidget install.
	presenter close.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testScrollableLayoutIsBuiltAsOneScrollingItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:
			(
				self
					scrolledButtonsOf:	presenter
			).

	self
		assert:	widget item class objectiveCClassName
		equals:	'NSCustomTouchBarItem'.

	self
		assert:	widget item view class objectiveCClassName
		equals:	'NSScrollView'.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testScrolledButtonRunsItsAction [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:
			(
				self
					scrolledButtonsOf:	presenter
			).

	(
		self
			viewsOfScrollItem:	widget item
	) first
		performClick:	nil.

	self
		assert:	presenter actionCount
		equals:	1.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testScrolledLabelChangeIsShown [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:
			(
				self
					scrolledButtonsOf:	presenter
			).

	presenter button
		label:	'Changed'.

	self
		assert:
		(
			self
				viewsOfScrollItem:	widget item
		) first title UTF8String
		equals:	'Changed'.
]

{ #category : 'tests' }
ScrollableAdapterTouchBarRudesheimTest >> testScrolledPresenterIsAccepted [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:
			(
				SpScrollableLayout
					with:
					(
						presenter
							instantiate:	Rudesheim TouchBar Presenter Demo
					)
			).

	self
		assert:
		(
			self
				viewsOfScrollItem:	widget item
		) size
		equals:	2.
]

{ #category : 'building' }
ScrollableAdapterTouchBarRudesheimTest >> viewsOfScrollItem: anItemObjectObjectiveCRudesheim [
	|
		views
	|

	views := anItemObjectObjectiveCRudesheim view documentView arrangedSubviews.

	^
	(
		1
			to:	views count
	)
		collect:
		[ :anIndexInteger |
			views
				objectAtIndex:	anIndexInteger - 1.
		].
]

{ #category : 'accessing' }
ScrollableAdapterTouchBarRudesheimTest >> widthOf: aViewObjectObjectiveCRudesheim [
	"The Objective-C bridge passes no structures, so the frame is read as text: NSRect: {{x, y}, {width, height}}."
	|
		description
		numbers
	|

	description :=
	(
		aViewObjectObjectiveCRudesheim
			valueForKey:	'frame'
	) description UTF8String.

	numbers :=
	(
		description
			copyAfter:	$:
	)
		findTokens:	'{}, '.

	^ numbers third asNumber.
]
