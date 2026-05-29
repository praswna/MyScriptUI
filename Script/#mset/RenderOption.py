import mset
import os

scenePath = os.path.dirname(mset.getScenePath())

scene = mset.getAllObjects()

for o in scene:
    if isinstance(o, mset.RenderObject):
        ro: mset.RenderObject = o

#### Render Settings ####

    #### Lighting

        ### RayTracing
        ro.options.useRayTracing = True #실시간 레이 트레이싱 활성화 여부입니다.
        ro.options.rayTraceAdvancedSampling = True #고급 샘플링 사용 여부입니다. 조명이 많은 장면에서 노이즈를 줄입니다. 렌더링 시간과 뷰포트 성능에 중간 정도의 영향을 미칩니다.
        ro.options.rayTraceCaustics = 2 # 광선 추적 시 화선 품질.

        ro.options.rayTraceBounces = 2 # 레이가 수행할 수 있는 최대 바운스 수입니다.
        ro.options.rayTraceTransmissionBounces = 4 # 광선이 수행할 수 있는 Transmission 바운스의 최대 수입니다.

        ro.options.rayTraceDirectRadianceClamp = 50 #광선 추적 시 허용되는 최대 직접 밝기입니다. 반딧불을 줄이는 데 유용합니다.
        ro.options.rayTraceIndirectRadianceClamp = 25 #광선 추적 시 허용되는 최대 간접 밝기입니다. 반딧불을 줄이는 데 유용합니다.
        ro.options.rayTraceDiffuseIntensity = 1 # 확산 상호 작용의 기본 강도입니다. 보다 스타일리시한 모양을 위해 크기를 조정할 수 있습니다.
        ro.options.rayTraceReflectionIntensity = 1 # 반사 상호 작용의 기본 강도입니다. 보다 스타일리시한 모양을 위해 크기를 조정할 수 있습니다.


        ### Viewport
        ro.options.rayTraceSampleAccumulation = 300 #각 프레임에서 뷰포트에서 추적할 수 있는 총 샘플 수입니다.
        ro.options.rayTraceSampleCount = 1 # 각 프레임에서 뷰포트에서 추적할 수 있는 샘플 수입니다.
            ## Denoise
        ro.options.rayTraceDenoiseMode = "cpu"
        ro.options.rayTraceDenoiseQuality = "medium"
        ro.options.rayTraceDenoiseStrength = 0.8

        ### Raster
            #래스터(Raster)는 많은 양의 픽셀(Pixel)이 모여 하나의 이미지를 구성하는 방식입니다.
            #비트의 지도라는 뜻에서 비트맵(Bitmap)이라고 불리기도 합니다.

            ### Shadow
        ro.options.shadowQuality = "mega" # 그림자 품질. 유효한 값은 '낮음', '높음' 및 '메가'입니다.
        ro.options.useShadowCascades = True # 방향성 조명에 계단식 그림자 맵을 사용합니다. 이것은 더 큰 장면에서 더 나은 해상도 분포를 제공할 수 있습니다.
        ro.options.shadowCascadeDistance = 0.8 # 카메라에서 가장 먼 그림자 계단식 거리에 대한 바이어스 값입니다.
      
            ### Occulusion
        ro.options.occlusionMode = "Disabled" # 폐색 모드. 유효한 값은 'Disabled', 'Screen', 'Raytraced'입니다.
        ro.options.occlusionStrength = 1.4 
        ro.options.occlusionSize = 0.04 # 오클루전의 반지름 크기입니다. 0.0보다 큰 숫자일 수 있습니다.
        
        ro.options.occludeAmbient = True # 화면 공간 주변 폐색이 래스터 렌더링에서 주변광을 가려야 하는지 여부입니다.
        ro.options.occludeDiffuse = False # 화면 공간 주변 폐색이 래스터 렌더링에서 확산광을 가려야 하는지 여부입니다.
        ro.options.occludeSpecular = False # 화면 공간 주변 폐색이 래스터 렌더링에서 반사광을 가려야 하는지 여부입니다.

            ### Reflection
        ro.options.useReflections = False # Local Reflections : 화면 공간 반사를 활성화할지 여부입니다.
        ro.options.reflectionIntensity = 1


        ro.options.reflectDiffuse = False # Local Diffuse : 화면 공간 반사를 활성화할지 여부입니다.
        ro.options.reflectionDiffuseIntensity = 1 # 확산 반사의 밝기 수준입니다.
        ro.options.reflectionDiffuseDistance = 14 # 거리 확산 반사가 전파되도록 허용해야 합니다.

        #### Common
        ro.options.shadowBias = 0.04


        
    #### Output
        # Images
        ro.images.outputPath = scenePath # 이 출력 디렉토리.

        ro.images.height = 300 # 이 출력의 높이입니다.
        ro.images.width = 300 # 이 출력의 너비입니다.
        ro.images.format = "png" # 이 내보내기의 출력 형식입니다. 'JPEG', 'PNG', 'TGA', 'PSD', 'PSD(16비트)', 'EXR(16비트)', 'EXR(32비트)', 'DDS(16-비트)'가 될 수 있습니다. 비트)', 'DDS(32비트)', 'PFM(32비트)', MacOS의 'MP4 Lossless' 또는 Windows의 'AVI Lossless', 'MPEG4' 또는 'Auto'.
        ro.images.samples = 300 # 이 출력에 사용된 샘플 수입니다.
        ro.images.overwrite = True # 이 출력이 동일한 이름으로 파일을 덮어써야 하는지 여부입니다.
        ro.images.transparency = True # 이 출력이 투명해야 하는지 여부입니다.

        # Denoise
        ro.images.rayTraceDenoiseMode = "cpu" # 현재 노이즈 제거 모드입니다. '꺼짐', 'cpu' 또는 'gpu'일 수 있습니다.
        ro.images.rayTraceDenoiseQuality = "medium" # 노이즈 제거 품질의 현재 수준입니다. '낮음', '중간' 또는 '높음'일 수 있습니다.
        ro.images.rayTraceDenoiseStrength = 0.7 # 노이즈 제거 품질의 현재 수준입니다. 0.0에서 1.0 사이의 값입니다.

        #videos
        ro.videos.outputPath = scenePath # 이 출력 디렉토리.

        ro.videos.height = 300 # 이 출력의 높이입니다.
        ro.videos.width = 300 # 이 출력의 너비입니다.
        ro.videos.format = "png" # 이 내보내기의 출력 형식입니다. 'JPEG', 'PNG', 'TGA', 'PSD', 'PSD(16비트)', 'EXR(16비트)', 'EXR(32비트)', 'DDS(16-비트)'가 될 수 있습니다. 비트)', 'DDS(32비트)', 'PFM(32비트)', MacOS의 'MP4 Lossless' 또는 Windows의 'AVI Lossless', 'MPEG4' 또는 'Auto'.
        ro.videos.samples = 300 # 이 출력에 사용된 샘플 수입니다.
        ro.videos.overwrite = True # 이 출력이 동일한 이름으로 파일을 덮어써야 하는지 여부입니다.
        ro.videos.transparency = True # 이 출력이 투명해야 하는지 여부입니다.

        # Denoise
        ro.videos.rayTraceDenoiseMode = "cpu" # 현재 노이즈 제거 모드입니다. '꺼짐', 'cpu' 또는 'gpu'일 수 있습니다.
        ro.videos.rayTraceDenoiseQuality = "medium" # 노이즈 제거 품질의 현재 수준입니다. '낮음', '중간' 또는 '높음'일 수 있습니다.
        ro.videos.rayTraceDenoiseStrength = 0.7 # 노이즈 제거 품질의 현재 수준입니다. 0.0에서 1.0 사이의 값입니다.
