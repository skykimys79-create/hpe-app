# PyInstaller Runtime Hook — mediapipe.tasks.c 패키지 등록
# PyInstaller의 PYZ 임포터가 mediapipe.tasks.c 패키지를 찾지 못하는 문제 해결
# importlib.resources.files('mediapipe.tasks.c') 호출 시 DLL 경로를 정확히 찾도록 함
#
# 문제 히스토리:
# 1. __spec__ = None → "'NoneType' object has no attribute 'name'"
# 2. ModuleSpec(loader=None) → OrphanPath (importlib.resources가 파일 경로 해석 실패)
# 3. 해결: spec_from_file_location + SourceFileLoader → 정상 경로 해석

import sys
import os
import types

if getattr(sys, 'frozen', False):
    _base = sys._MEIPASS
    _mp_c_dir = os.path.join(_base, 'mediapipe', 'tasks', 'c')

    if os.path.isdir(_mp_c_dir):
        _init_path = os.path.join(_mp_c_dir, '__init__.py')

        # SourceFileLoader + spec_from_file_location 사용
        # → importlib.resources.files()가 실제 파일시스템 경로를 정확히 해석
        from importlib.machinery import SourceFileLoader
        from importlib.util import spec_from_file_location

        _loader = SourceFileLoader('mediapipe.tasks.c', _init_path)
        _spec = spec_from_file_location(
            'mediapipe.tasks.c',
            _init_path,
            loader=_loader,
            submodule_search_locations=[_mp_c_dir],
        )

        _pkg = types.ModuleType('mediapipe.tasks.c')
        _pkg.__path__ = [_mp_c_dir]
        _pkg.__file__ = _init_path
        _pkg.__package__ = 'mediapipe.tasks.c'
        _pkg.__loader__ = _loader
        _pkg.__spec__ = _spec
        sys.modules['mediapipe.tasks.c'] = _pkg

        print(f'[RuntimeHook] mediapipe.tasks.c registered: {_mp_c_dir}')
        print(f'[RuntimeHook] libmediapipe.dll exists: {os.path.exists(os.path.join(_mp_c_dir, "libmediapipe.dll"))}')
    else:
        print(f'[RuntimeHook] WARNING: mediapipe/tasks/c/ not found at {_mp_c_dir}')
