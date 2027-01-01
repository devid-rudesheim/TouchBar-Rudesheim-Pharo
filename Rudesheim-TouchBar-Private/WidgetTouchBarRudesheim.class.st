"
A Touch Bar item built for one Spec2 presenter: the identifier under which the NSTouchBar lists it and the Objective-C item itself.
"
Class {
	#name : 'WidgetTouchBarRudesheim',
	#superclass : 'Object',
	#instVars : [
		'identifier',
		'item'
	],
	#category : 'Rudesheim-TouchBar-Private-Widget',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Widget'
}

{ #category : 'instance creation' }
WidgetTouchBarRudesheim class >> identifier: anIdentifierString
item: anItemObjectObjectiveCRudesheim [
	^ self new
		identifier:	anIdentifierString;
		item:	anItemObjectObjectiveCRudesheim;
		yourself.
]

{ #category : 'building' }
WidgetTouchBarRudesheim >> addViewsTo: aStackViewObjectObjectiveCRudesheim [
	aStackViewObjectObjectiveCRudesheim
		addArrangedSubview:	self item view.
]

{ #category : 'building' }
WidgetTouchBarRudesheim >> asTouchBar [
	"A single item as a Touch Bar of its own."
	^ Rudesheim TouchBar ContainerWidget new
		add:	self;
		asTouchBar.
]

{ #category : 'testing' }
WidgetTouchBarRudesheim >> ensureShowableInPopover [
	"Any single item can be shown in a popover."
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> identifier [
	^ identifier.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> identifier: anIdentifierString [
	identifier := anIdentifierString assertNotNilRudesheim.
]

{ #category : 'installation' }
WidgetTouchBarRudesheim >> install [
	"A single item as the whole Touch Bar of the application."
	^ Rudesheim TouchBar ContainerWidget new
		add:	self;
		install.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> item [
	^ item.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> item: anItemObjectObjectiveCRudesheim [
	item := anItemObjectObjectiveCRudesheim assertNotNilRudesheim.
]
