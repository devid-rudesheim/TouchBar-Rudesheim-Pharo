Class {
	#name : 'PresenterTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#traits : 'TMacTestTouchBarRudesheimTest',
	#classTraits : 'TMacTestTouchBarRudesheimTest classTrait',
	#category : 'Rudesheim-TouchBar-Private-Tests-Presenter',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Presenter'
}

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testButtonActionRunsThroughTheNativeItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	widget children first item view
		performClick:	nil.

	self
		assert:	presenter actionCount
		equals:	1.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testButtonLabelIsPassedToTheItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	presenter button
		label:	'Changed'.

	self
		assert:	widget children first item title UTF8String
		equals:	'Changed'.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testItemsAreBuiltInLayoutOrder [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	self
		assert:	widget children size
		equals:	2.

	self
		assert:	widget children first item class objectiveCClassName
		equals:	'NSButtonTouchBarItem'.

	self
		assert:	widget children last item class objectiveCClassName
		equals:	'NSSliderTouchBarItem'.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testNilInstalledWidgetIsRejected [
	self
		should:
		[
			self newDemoPresenter
				installedWidget:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testPresenterActionRunsTheHandler [
	|
		presenter
	|

	presenter := self newDemoPresenter.

	presenter
		buildWithLayout:	presenter defaultLayout.

	presenter button performAction.

	self
		assert:	presenter actionCount
		equals:	1.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testSliderDragReachesThePresenter [
	|
		presenter
		slider
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	slider := widget children last item slider.

	slider
		setDoubleValue:	70.0;
		performClick:	nil.

	self
		assert:	presenter sliderValue
		equals:	70.0.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testSliderValueIsPassedToTheItem [
	|
		presenter
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	presenter slider
		value:	55.

	self
		assert:	widget children last item slider doubleValue
		equals:	55.0.
]

{ #category : 'tests' }
PresenterTouchBarRudesheimTest >> testTouchBarListsTheItems [
	|
		presenter
		touchBar
		widget
	|

	presenter := self newDemoPresenter.

	widget :=
		presenter
			buildWithLayout:	presenter defaultLayout.

	touchBar := widget asTouchBar.

	self
		assert:	touchBar defaultItemIdentifiers count
		equals:	2.
]
