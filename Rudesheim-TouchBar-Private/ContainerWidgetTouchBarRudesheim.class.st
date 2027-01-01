"
The root of a Touch Bar: the widgets of a horizontal box layout, in order. It builds the NSTouchBar for them and installs it on the application.
"
Class {
	#name : 'ContainerWidgetTouchBarRudesheim',
	#superclass : 'WidgetTouchBarRudesheim',
	#instVars : [
		'children'
	],
	#category : 'Rudesheim-TouchBar-Private-Widget',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Widget'
}

{ #category : 'building' }
ContainerWidgetTouchBarRudesheim >> add: aWidgetWidgetTouchBarRudesheim [
	self children
		add:	aWidgetWidgetTouchBarRudesheim.
]

{ #category : 'building' }
ContainerWidgetTouchBarRudesheim >> asTouchBar [
	|
		touchBar
		identifiers
		items
	|

	touchBar :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSTouchBar'
	) alloc init.

	identifiers :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSMutableArray'
	) alloc init.

	items :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSMutableSet'
	) alloc init.

	self children
		do:
		[ :each |
			identifiers
				addObject:	each identifier.

			items
				addObject:	each item.
		].

	touchBar
		setDefaultItemIdentifiers:	identifiers;
		setTemplateItems:	items.

	^ touchBar.
]

{ #category : 'accessing' }
ContainerWidgetTouchBarRudesheim >> bridge [
	^ Rudesheim TouchBar Bridge uniqueInstance.
]

{ #category : 'accessing' }
ContainerWidgetTouchBarRudesheim >> children [
	^ children
		ifNil:
		[
			children := self defaultChildren.
		].
]

{ #category : 'defaults' }
ContainerWidgetTouchBarRudesheim >> defaultChildren [
	^ OrderedCollection new.
]

{ #category : 'building' }
ContainerWidgetTouchBarRudesheim >> addViewsTo: aStackViewObjectObjectiveCRudesheim [
	self children
		do:
		[ :each |
			each
				addViewsTo:	aStackViewObjectObjectiveCRudesheim.
		].
]

{ #category : 'testing' }
ContainerWidgetTouchBarRudesheim >> ensureShowableInPopover [
	self children
		do:
		[ :each |
			each ensureShowableInPopover.
		].
]

{ #category : 'installation' }
ContainerWidgetTouchBarRudesheim >> install [
	self bridge
		installTouchBar:	self asTouchBar.
]
