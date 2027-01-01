Class {
	#name : 'TouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Namespace',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Namespace'
}

{ #category : 'tests' }
TouchBarRudesheimTest >> testDemoMembers [
	self
		assert:	Rudesheim TouchBar Presenter Demo
		equals:	DemoPresenterTouchBarRudesheim;
		assert:	Rudesheim TouchBar Presenter Popover Demo
		equals:	DemoPopoverPresenterTouchBarRudesheim.
]

{ #category : 'tests' }
TouchBarRudesheimTest >> testMembers [
	|
		root
	|

	root := Rudesheim TouchBar.

	self
		assert:	root AbstractAdapter
		equals:	AbstractAdapterTouchBarRudesheim;
		assert:	root ActionTarget
		equals:	ActionTargetTouchBarRudesheim;
		assert:	root AdapterBindings
		equals:	AdapterBindingsTouchBarRudesheim;
		assert:	root Backend
		equals:	BackendTouchBarRudesheim;
		assert:	root BoxAdapter
		equals:	BoxAdapterTouchBarRudesheim;
		assert:	root Bridge
		equals:	BridgeTouchBarRudesheim;
		assert:	root ButtonAdapter
		equals:	ButtonAdapterTouchBarRudesheim;
		assert:	root Configuration
		equals:	ConfigurationTouchBarRudesheim;
		assert:	root ContainerWidget
		equals:	ContainerWidgetTouchBarRudesheim;
		assert:	root Error
		equals:	ErrorTouchBarRudesheim;
		assert:	root Presenter
		equals:	PresenterTouchBarRudesheim;
		assert:	root SliderAdapter
		equals:	SliderAdapterTouchBarRudesheim;
		assert:	root PopoverAdapter
		equals:	PopoverAdapterTouchBarRudesheim;
		assert:	root ScrollableAdapter
		equals:	ScrollableAdapterTouchBarRudesheim;
		assert:	root ScrollableWidget
		equals:	ScrollableWidgetTouchBarRudesheim;
		assert:	root ScrolledPopoverError
		equals:	ScrolledPopoverErrorTouchBarRudesheim;
		assert:	root Presenter Popover
		equals:	PopoverPresenterTouchBarRudesheim;
		assert:	root NestedPopoverError
		equals:	NestedPopoverErrorTouchBarRudesheim;
		assert:	root PopoverWidget
		equals:	PopoverWidgetTouchBarRudesheim;
		assert:	root TargetClassError
		equals:	TargetClassErrorTouchBarRudesheim;
		assert:	root UnsupportedLayoutError
		equals:	UnsupportedLayoutErrorTouchBarRudesheim;
		assert:	root Widget
		equals:	WidgetTouchBarRudesheim;
		yourself.
]
