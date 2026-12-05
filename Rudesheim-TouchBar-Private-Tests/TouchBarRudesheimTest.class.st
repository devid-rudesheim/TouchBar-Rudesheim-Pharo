Class {
	#name : 'TouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests',
	#package : 'Rudesheim-TouchBar-Private-Tests'
}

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
		assert:	root TargetClassError
		equals:	TargetClassErrorTouchBarRudesheim;
		assert:	root UnsupportedLayoutError
		equals:	UnsupportedLayoutErrorTouchBarRudesheim;
		assert:	root Widget
		equals:	WidgetTouchBarRudesheim;
		yourself.
]
