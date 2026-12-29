Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB919606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=GyOZWZiC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=ak7QCXiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=XQxwwocMz2g/K98I+mEaNsQqc1nsflPE7rxLBllio8U=; b=GyOZWZiCdheE+V
	v2Xu0hM790xRiEYSXc2VdM1WWfL7nzwreOIx1lC366FiSVs55lEegkZBP3IpP2/d19eYUTF/kghtC
	AgKVSlExljZcLFIlU5x0a7apS82h+uY0Wqo6QXssiO9YVx5RVsxhpo8tMDUG+eX1QORX9f27z4QUk
	TvqUkdhzc25qqxHCs2XovVIOc646XKc71bHzk8ZklhbZHSStRUixZzVmCxFireZSwrkdUuDDJuIcv
	BQ4m1c0/cSauDPDphY7bnSaAbmIlU+XdmcF3c5Fzz/S5dFtaRTFGCk1BlpHpr1aoWhBcqBnBSkocS
	yzCOQQ0l9O41I2C46Qng==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibuf-0004P4-SX; Tue, 29 Dec 2026 13:27:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibue-0004Nr-1L
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:08 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuZ-0004lX-Ky
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date
 :Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=XQxwwocMz2g/K98I+mEaNsQqc1nsflPE7rxLBllio8U=; b=ak7QCXiwQJBLMzg
 dZ3DyV7wVfj4VNhNCGQebrkC55VMI5P4SPWnFr2t/Ck7nvoXQ2BqovQzwgXEO4uUb4VzL8XXrs2yD
 ZE9UVzOAxzNMKkUI9XDXBSPx/WGjjkHQ+2lFSEt+xSZM5laYYQbYSHCpwfU7BGAg8FWsGOvaXNUw4
 L4=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 00/56] Introduce helper-to-tcg
Date: Tue, 29 Dec 2026 19:32:15 +0100
Message-ID: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all, this patchset introduces helper-to-tcg, a LLVM based build-time
C to TCG translator, as a QEMU subproject.  The purpose of this tool is
to simplify implementation of instructions in TCG by automatically
translating helper functions for a given target to TCG.  It may also be
used as a standalone tool for getting a base TCG implementation for
complicated instructions.

See KVM forum 2023 and 2025 presentations which give an overview of its
application to Hexagon and RISCV: 

  - https://www.youtube.com/watch?v=Gwz0kp7IZPE
  - https://www.youtube.com/watch?v=7qIwraM3-4I

As an example, consider the following helper function implementation of
a Hexagon instruction for performing a 2-element scalar product, using
signed saturated arithmetic

  void HELPER(V6_vdmpyhvsat)(void * restrict VdV_void,
                             void * restrict VuV_void,
                             void * restrict VvV_void)
  {
      fVFOREACH(32, i) {
          size8s_t accum = fMPY16SS(fGETHALF(0,VuV.w[i]),fGETHALF(0, VvV.w[i]));
          accum += fMPY16SS(fGETHALF(1,VuV.w[i]),fGETHALF(1, VvV.w[i]));
          VdV.w[i] = fVSATW(accum);
      }
  }

which at the end of the helper-to-tcg pipeline will have been converted
to the following LLVM IR

  define void @helper_V6_vdmpyhvsat(ptr %0, ptr %1, ptr %2) {
    %3 = call <32 x i32> @IdentityMap(ptr %1)
    %4 = call <32 x i32> @VecShlScalar(<32 x i32> %3, i32 16)
    %5 = call <32 x i32> @VecAShrScalar(<32 x i32> %4, i32 16)
    %6 = call <32 x i32> @IdentityMap(ptr %2)
    %7 = call <32 x i32> @VecShlScalar(<32 x i32> %6, i32 16)
    %8 = call <32 x i32> @VecAShrScalar(<32 x i32> %7, i32 16)
    %9 = mul nsw <32 x i32> %8, %5
    %10 = call <32 x i32> @VecAShrScalar(<32 x i32> %3, i32 16)
    %11 = call <32 x i32> @VecAShrScalar(<32 x i32> %6, i32 16)
    %12 = mul nsw <32 x i32> %11, %10
    call void @VecSignedSatAddStore(ptr %0, <32 x i32> %9, <32 x i32> %12)
    ret void
  }

which, in TCG, gets emitted as

  void emit_V6_vdmpyhvsat(TCGv_ptr VdV_void,
                          TCGv_ptr VuV_void,
                          TCGv_ptr VvV_void)
  {
      VectorMem mem = {0};
      TCGv_ptr vec5 = temp_new_gvec(&mem, 128);
      tcg_gen_gvec_shli_var(MO_32, vec5, 0, VuV_void, 0, 16, 128, 128);
      TCGv_ptr vec4 = temp_new_gvec(&mem, 128);
      tcg_gen_gvec_sari_var(MO_32, vec4, 0, vec5, 0, 16, 128, 128);
      TCGv_ptr vec6 = temp_new_gvec(&mem, 128);
      tcg_gen_gvec_shli_var(MO_32, vec6, 0, VvV_void, 0, 16, 128, 128);
      tcg_gen_gvec_sari_var(MO_32, vec5, 0, vec6, 0, 16, 128, 128);
      tcg_gen_gvec_mul_var(MO_32, vec4, 0, vec5, 0, vec4, 0, 128, 128);
      tcg_gen_gvec_sari_var(MO_32, vec6, 0, VuV_void, 0, 16, 128, 128);
      tcg_gen_gvec_sari_var(MO_32, vec5, 0, VvV_void, 0, 16, 128, 128);
      tcg_gen_gvec_mul_var(MO_32, vec5, 0, vec5, 0, vec6, 0, 128, 128);
      tcg_gen_gvec_ssadd_var(MO_32, VdV_void, 0, vec4, 0, vec5, 0, 128, 128);
  }

consisting of a few vectorized shifts, multiplications, and a signed
saturated add.

For a more in-depth usage guide see `subprojects/helper-to-tcg/README.md`.

Limitations:
  - Can emit complicated vector operations that are not the most
    host-friendly, identifying and emitting custom GVec patterns would
    be interesting.

  - Currently building both "hexagon-linux-user" and "hexagon-softmmu" at
    the same time is broken.  helper-to-tcg is only ran once for the first
    entry in "compile-commands.json", that being user-mode in this case.

Patchset overview:
  1. helper-to-tcg (patches 5-39) - Introduces the actual translator as
     a QEMU subproject.

  2. Fills gaps in TCG instructions (patches 1,3) - Adds additional GVec
     functions used by vector output, along with functions for bitreversal.

  3. Mapping of cpu state (patch 2) - helper-to-tcg needs information
     about the offsets of fields in the cpu state that correspond to TCG
     globals, so these can be emitted in the output code.  For this
     purpose, a target may define an array of `struct cpu_tcg_mapping`
     to map fields in the cpu state to TCG globals in a declarative way.
     This global array can be parsed by helper-to-tcg, and replaces
     manually calling tcg_global_mem_new*() in frontend.

  4. Increases TCG stack frame size (patch 3) - by utilizing the LLVM
     auto-vectorizer, helper-to-tcg can produce quite complicated GVec
     code requiring a lot of stack space.  Especially so for Hexagon
     where a single instruction packet can contain multiple vector
     instructions.

  5. Applies helper-to-tcg to Hexagon (patches 43-55) - helper-to-tcg is
     used on the Hexagon frontend to translate a majority of helper
     functions in place of idef-parser.

  6. End-to-end instruction tests (patch 41) and docker tests for supported
     LLVM versions (patch 42) are added to make maintainence easier by catching
     regressions early.  The end-to-end tests are based off of emitted TCG code
     and can vary between LLVM versions.

Below is a table of translated instructions by helper-to-tcg vs idef-parser. 

                      user-mode                       system-mode
   LLVM     helper-to-tcg   idef-parser     helper-to-tcg   idef-parser
   18       1339            173             1408            129
   19       1480            33              1409            129
   20       1511            2               1409            129
   21       1513            0               1411            127
   22       1515            0               1413            127
   23       1515            0               1413            127
  
For user-mode, the bulk of LLVM 18,19 translation failures falling back to
idef-parser, are due to unsupported `select` instructions on pointers.  The
remaining 2 failures in LLVM 20 are vector instructions using too much vector
memory, current limit is a total of 1024 bytes.

For system-mode 127 of the failures are due to calls to `cpu_mmu_index()` which
turns into an indirect call.  The 2 extras for LLVM 18-20 are again vector
instructions using too much memory.  The `cpu_mmu_index()` call should be
dealt with and removed by helper-to-tcg, since we rely on `ctx->mmu_idx` for
fetching the mmu index anyway.

- General changes:
  - Dropped `inline` on member functions (Ale). Reusable passes
    with clear results have been split off into smaller analysis passes (Ale).

  - Moved commandline options to relevant passes (Ale).

  - Shifted LLVM version support 15-21 -> 18-23

  - Failed translations reported by default, use `--silent-errors` to disable.

  - `DisasContext` only passed to functions that need it (or request it via
    "forward-context" annotation).  Functions taking `DisasContext` need to be
    called manually, `--output-manual-call=file` lists all translated functions
    requiring manual calls.

  - More comment and documentation coverage.

- New patches:
  - [PATCH v3 56/56] Add helper-to-tcg to MAINTAINERS
    Missed in last version.

  - [PATCH v3 53/56] target/hexagon: Handle CHECK_NOSHUF
    Use call-to-declaration to manually handle CHECK_NOSHUF.

  - [PATCH v3 52/56] target/hexagon: Pass slotval as immediate to emitted code
    Needed to forward `slotval` to emitted functions which need to be called
    manaully.

  - [PATCH v3 47/56] target/hexagon: Widen slot_cancelled to uint32_t
    Bugfix, caught by compile-time checks in "tcg-global-mappings.h".

  - [PATCH v3 46/56] target/hexagon: Add temporary vector storage
    Using the existing `tmp_VRegs` is not possible without occupancy tracking to
    avoiding overwriting `.tmp` values in packets, just go back to defining our
    own memory.

  - [PATCH v3 45/56] target/hexagon: Ignore clang self-assignment warnings
    Bugfix, --disable-hexagon-idef-parser is broken upstream due to temporary
    instructions with self-assignments.

  - [PATCH v3 44/56] target/hexagon: Chain TBs ending with DISAS_TOO_MANY
    Hexagon packets can produce a lot of tinycode, if a packet in a hot path
    gets split due to being too long, we don't want to return to the translation
    loop everytime.

  - [PATCH v3 43/56] target/hexagon: Prioritize overrides over idef-parser
    Upstream, idef-parser doesn't read the overrides-file and therefore ends up
    translating a bunch of functions with overrides.

  - [PATCH v3 34/56] helper-to-tcg: TcgGenPass, emit scaffolding for generated code
    Split out from `Introduce TcgGenPass`.

  - [PATCH v3 31/56] helper-to-tcg: TcgGenPass, introduce StringBuilder
    Bulk string ownership and management in the backend.  Simplifies lifetime
    management of strings and allows us to use `StringRef` everywhere.

  - [PATCH v3 24/56] helper-to-tcg: PrepareForTcgPass, drop empty switch blocks
    Skip unreachable default blocks (comes from fully covered `switch`s and
    survives optimization) and fallthrough instead, removes a lot of
    unnecessary branches.

  - [PATCH v3 22/56] helper-to-tcg: Introduce MapTcgGlobalAnalysis
    Split out from `PrepareForTcgPass` into a separate analysis.

  - [PATCH v3 17/56] helper-to-tcg: Introduce MapDebugInfoAnalysis
    Split out from `PrepareForOptPass` into a separate analysis.

  - [PATCH v3 11/56] helper-to-tcg: Introduce MapAnnotationAnalysis
    Split out from `PrepareForOptPass` into a separate analysis.

  - [PATCH v3 04/56] tcg: Add more tcg_gen_gvec_*_var() variants
    Switched to representing vectors using `TCGv_ptr` and an immediate offset,
    allows us to use existing `gen_helper_*()` calls without any special-casing
    for vector arguments.  Also enables Hexagon system-mode support for emitted
    code, since system-mode HVX and HLX vectors don't live in `CPUArchState`.

- Bugfixes:
  - Treat `i8` and `i16` as unsigned to avoid accidental C integer promotions
    turning expressions signed.

  - Stores of scalars to vectors were silently dropped.

  - Vector size-changing operations ignored the target vector layout.

- Changes in v3:
  - [PATCH v2 01/50] accel/tcg: Add bitreverse and funnel-shift runtime helper
    functions Dropped funnel-shift helper, we could instead reuse
    `tcg_gen_extract2()` (Richard).
  
  - [PATCH v2 02/50] accel/tcg: Add getpc helper
    Dropped patch, work around `llvm.returnaddress` using "call-to-declaration"s
    to manually map problematic calls.
  
  - [PATCH v2 03/50] tcg: Introduce tcg-global-mappings
    Removed global, catch type issues at compile time, use
    `tcg_global_mem_internal()` (Richard).
  
  - [PATCH v2 04/50] tcg: Increase maximum TB size
    Reworded to increasing stack size and renamed to "tcg: Increase TCG stack
    frame size"(Richard).
  
  - [PATCH v2 05/50] tcg: Expose tcg_gen_ussub_sat()
    Dropped patch, available upstream.
  
  - [PATCH v2 07/50] helper-to-tcg: Introduce get-llvm-ir.py
    Fail on subcommand failure, use LLVM bitcode, and track header dependencies
    when generating LLVM IR (Ale).
  
  - [PATCH v2 08/50] helper-to-tcg: Handle LLVM version compatibility
    Drop isFunctionQemuHelper/isFunctionQemuLoadStore in favour of
    `startswith` which requires no compatability for LLVM 18-23 (Ale).
  
  - [PATCH v2 11/50] helper-to-tcg: Add simple error creation helper
    Lazily serialize `Value *`s when printing.
  
  - [PATCH v2 13/50] helper-to-tcg: PrepareForOptPass, demangle function names
    Use existing demangler (Ale).
  
  - [PATCH v2 14/50] helper-to-tcg: PrepareForOptPass, map annotations
    Static assert size of annotation map elements, test function annotations for
    equality (Ale).
    Moved into separate analysis.
  
  - [PATCH v2 15/50] helper-to-tcg: PrepareForOptPass, cull unused functions
    Iterate forward over callgraph from initially annotated functions, report
    skipped annotated functions to user, s/cull/purge (Ale).
  
  - [PATCH v2 16/50] helper-to-tcg: PrepareForOptPass, undef llvm.returnaddress
    Drop all llvm.returnaddress intrinsics, and force users to work around it
    using call-to-declarations.
  
  - [PATCH v2 18/50] helper-to-tcg: PrepareForOptPass, collect debuginfo
    Moved into separate analysis.
  
  - [PATCH v2 20/50] helper-to-tcg: Introduce pseudo instructions
    Moved to namespace, opted to preserve a naked "enum" for pseudo instructions
    similar to how LLVM deals with intrinsics.  Removed global `Function *` to
    `ID` map since it breaks serializability of the IR, and perform the mapping
    inline using a `StringSwitch`.  A `StringSwitch` is slower than a `DenseMap`
    but benchmarking revealed this to be a cold path, most time is spend in
    LLVMs optimization pass. (Ale)
  
  - [PATCH v2 23/50] helper-to-tcg: PrepareForTcgPass, remove functions with cycles
    Renamed to "PrepareForTcgPass, remove unsupported functions", also drops
    functions with multiple or non-terminating returns (UnifyFunctionExitNodes
    was dropped in LLVM 22), and functions with indirect calls or vectors of
    pointers.
  
  - [PATCH v2 25/50] helper-to-tcg: PrepareForTcgPass, map TCG globals
    Moved into separate analysis.
  
  - [PATCH v2 26/50] helper-to-tcg: PrepareForTcgPass, transform GEPs
    Split GEPs with select indices to multiple GEPs, allows computing total
    offsets and mapping each GEP to a global accsess.
  
  - [PATCH v2 27/50] helper-to-tcg: PrepareForTcgPass, canonicalize IR
    For guest loads and stores, take alignment, endianness and sign from
    MemOpIdx. Renamed to "PrepareForTcgPass, TCG instruction selection" (Ale).
  
  - [PATCH v2 30/50] helper-to-tcg: Introduce TcgGenPass
    Parts have been split off into the new patch "TcgGenPass, emit scaffolding
    for generated code", and parts have been folded into relevant patches.
  
  - [PATCH v2 32/50] helper-to-tcg: TcgGenPass, introduce Value <-> TcgV map
    Renamed to "introduce Value to TcgV map", function declarations have been
    moved into patches defined them.
    
  - [PATCH v2 33/50] helper-to-tcg: TcgGenPass, add structs for string emission
    Support vector reductions.
    Renamed to "TcgGenPass, add structs for emitting TCG and C code".
  
  - [PATCH v2 37/50] helper-to-tcg: TcgGenPass, emit TCG strings
    Pattern match extract/sextract/deposit bitops in IR instead of mapping calls
    to known bitops, resulted in smaller output TCg by matching a lot of bit
    operations from `fSET/fGET` Hexagon macros.
    Renamed "TcgGenPass, map and emit TCG operations".
  
  - [PATCH v2 39/50] helper-to-tcg: Add end-to-end tests
    Only keep reference output for LLVM versions where output changes, newer
    versions use the latest reference.
  
  - [PATCH v2 40/50] test: helper-to-tcg docker tests
    Use Debian 13, fetch LLVM 18 and 19 from repositories and 20-23 from
    apt.llvm.org.  Include Hexagon toolchain and run check-tcg tests
    (Ale, Pierrick).
  
  - [PATCH v2 41/50] target/hexagon: Add get_tb_mmu_index()
    Dropped patch in favour of using `--mmu-index-expr` and accessing it from
    `DisasContext`.
  
  - [PATCH v2 42/50] target/hexagon: Increase VECTOR_TEMPS_MAX
    Dropped patch, we define our own memory due to overlap with `.tmp` usage
    from existing helpers.
  
  - [PATCH v2 44/50] target/hexagon: Keep gen_slotval/check_noshuf for
    helper-to-tcg Dropped patch, replaced by "target/hexagon: Handle
    CHECK_NOSHUF".
  
  - [PATCH v2 46/50] target/hexagon: Split probe_and_commit helper
    Dropped patch, no longer needed, replaced by CHECK_NOSHUF patch.
  
  - [PATCH v2 48/50] target/hexagon: Manually call generated HVX instructions
    HVX code can now be called automatically via `gen_helper_*()` since vectors
    are passed via `TCGv_ptr`.
    Renamed "Manually call some emitted code" as code taking `DisasConext` must
    be called manually.

Anton Johansson (56):
  accel/tcg: Add bitreverse runtime helper functions
  tcg: Introduce tcg-global-mappings
  tcg: Increase TCG stack frame size
  tcg: Add more tcg_gen_gvec_*_var() variants
  Add helper-to-tcg subproject
  helper-to-tcg: Introduce get-llvm-ir.py
  helper-to-tcg: Handle LLVM version compatibility
  helper-to-tcg: Introduce custom LLVM pipeline
  helper-to-tcg: Add pipeline --debug and --debug-only
  helper-to-tcg: Add simple error creation helper
  helper-to-tcg: Introduce MapAnnotationAnalysis
  helper-to-tcg: Introduce PrepareForOptPass
  helper-to-tcg: PrepareForOptPass, demangle function names
  helper-to-tcg: PrepareForOptPass, purge unused functions
  helper-to-tcg: PrepareForOptPass, undef llvm.returnaddress
  helper-to-tcg: PrepareForOptPass, fixup inline attributes
  helper-to-tcg: Introduce MapDebugInfoAnalysis
  helper-to-tcg: Pipeline, run optimization pass
  helper-to-tcg: Introduce pseudo instructions
  helper-to-tcg: Add guest vector layout description
  helper-to-tcg: Introduce TcgV structure
  helper-to-tcg: Introduce MapTcgGlobalAnalysis
  helper-to-tcg: Introduce PrepareForTcgPass
  helper-to-tcg: PrepareForTcgPass, drop empty switch blocks
  helper-to-tcg: PrepareForTcgPass, remove unsupported functions
  helper-to-tcg: PrepareForTcgPass, demote PHI nodes
  helper-to-tcg: PrepareForTcgPass, transform GEPs
  helper-to-tcg: PrepareForTcgPass, TCG instruction selection
  helper-to-tcg: PrepareForTcgPass, identity map trivial expressions
  helper-to-tcg: Introduce TcgGenPass
  helper-to-tcg: TcgGenPass, introduce StringBuilder
  helper-to-tcg: TcgGenPass, add structs for emitting TCG and C code
  helper-to-tcg: TcgGenPass, introduce Value to TcgV map
  helper-to-tcg: TcgGenPass, emit scaffolding for generated code
  helper-to-tcg: TcgGenPass, linearize basic blocks
  helper-to-tcg: TcgGenPass, map arguments to TCG
  helper-to-tcg: TcgGenPass, propagate constant expressions
  helper-to-tcg: TcgGenPass, allocate TCG registers
  helper-to-tcg: TcgGenPass, map and emit TCG operations
  helper-to-tcg: Add README
  helper-to-tcg: Add end-to-end tests
  test: helper-to-tcg docker tests
  target/hexagon: Prioritize overrides over idef-parser
  target/hexagon: Chain TBs ending with DISAS_TOO_MANY
  target/hexagon: Ignore clang self-assignment warnings
  target/hexagon: Add temporary vector storage
  target/hexagon: Widen slot_cancelled to uint32_t
  target/hexagon: Provide env to tcg global mapping
  target/hexagon: Emit annotations for helpers
  target/hexagon: Use helper-to-tcg helper calls
  target/hexagon: Manually call some emitted code
  target/hexagon: Pass slotval as immediate to emitted code
  target/hexagon: Handle CHECK_NOSHUF
  target/hexagon: Use idef-parser as a fallback
  target/hexagon: Use helper-to-tcg
  Add helper-to-tcg to MAINTAINERS

 MAINTAINERS                                   |    8 +
 accel/tcg/tcg-runtime.c                       |   20 +
 accel/tcg/tcg-runtime.h                       |    5 +
 configs/targets/hexagon-linux-user.mak        |    1 +
 configs/targets/hexagon-softmmu.mak           |    1 +
 include/tcg/tcg-global-mappings.h             |  119 ++
 include/tcg/tcg-op-gvec-common.h              |   47 +
 include/tcg/tcg.h                             |    2 +-
 meson.build                                   |   11 +
 meson_options.txt                             |    2 +
 scripts/meson-buildoptions.sh                 |    5 +
 subprojects/helper-to-tcg/README.md           |  349 ++++
 subprojects/helper-to-tcg/get-llvm-ir.py      |  164 ++
 .../include/CmdLineCategories.hpp             |   24 +
 subprojects/helper-to-tcg/include/Error.hpp   |   50 +
 .../helper-to-tcg/include/HelperName.hpp      |   36 +
 .../helper-to-tcg/include/LlvmCompat.hpp      |  122 ++
 .../include/MapAnnotationAnalysis.hpp         |  145 ++
 .../include/MapDebugInfoAnalysis.hpp          |   76 +
 .../include/MapTcgGlobalAnalysis.hpp          |   67 +
 .../include/PrepareForOptPass.hpp             |   32 +
 .../include/PrepareForTcgPass.hpp             |   30 +
 .../helper-to-tcg/include/PseudoInst.hpp      |   78 +
 .../helper-to-tcg/include/PseudoInst.inc      |  102 ++
 .../helper-to-tcg/include/TcgGenPass.hpp      |   44 +
 subprojects/helper-to-tcg/include/TcgType.hpp |  301 ++++
 .../helper-to-tcg/include/VectorLayout.hpp    |  143 ++
 subprojects/helper-to-tcg/meson.build         |   74 +
 subprojects/helper-to-tcg/meson_options.txt   |    2 +
 subprojects/helper-to-tcg/src/LlvmCompat.cpp  |   61 +
 .../src/MapAnnotationAnalysis.cpp             |  135 ++
 .../src/MapDebugInfoAnalysis.cpp              |   86 +
 .../src/MapTcgGlobalAnalysis.cpp              |  170 ++
 subprojects/helper-to-tcg/src/Pipeline.cpp    |  286 ++++
 .../PrepareForOptPass/PrepareForOptPass.cpp   |  213 +++
 .../src/PrepareForTcgPass/IdentityMap.cpp     |  102 ++
 .../src/PrepareForTcgPass/IdentityMap.hpp     |   39 +
 .../PrepareForTcgPass/PrepareForTcgPass.cpp   |  182 +++
 .../TcgInstructionSelection.cpp               | 1331 +++++++++++++++
 .../TcgInstructionSelection.hpp               |   25 +
 .../src/PrepareForTcgPass/TransformGEPs.cpp   |  523 ++++++
 .../src/PrepareForTcgPass/TransformGEPs.hpp   |   45 +
 subprojects/helper-to-tcg/src/PseudoInst.cpp  |  190 +++
 .../src/TcgGenPass/LinearizeBlocks.cpp        |  125 ++
 .../src/TcgGenPass/LinearizeBlocks.hpp        |   34 +
 .../src/TcgGenPass/MapArguments.cpp           |  123 ++
 .../src/TcgGenPass/MapConstantExpressions.cpp |  352 ++++
 .../src/TcgGenPass/MapTcgOperations.cpp       | 1031 ++++++++++++
 .../src/TcgGenPass/MapTemporaries.cpp         |  597 +++++++
 .../src/TcgGenPass/StringBuilder.hpp          |   79 +
 .../helper-to-tcg/src/TcgGenPass/TcgEmit.cpp  | 1456 +++++++++++++++++
 .../helper-to-tcg/src/TcgGenPass/TcgEmit.hpp  |  292 ++++
 .../src/TcgGenPass/TcgGenPass.cpp             |  440 +++++
 .../src/TcgGenPass/ValueMapping.hpp           |  122 ++
 .../helper-to-tcg/tests/call-to-declaration.c |  145 ++
 .../helper-to-tcg/tests/call-translation.c    |   43 +
 subprojects/helper-to-tcg/tests/cpustate.c    |   66 +
 .../helper-to-tcg/tests/forward-context.c     |   21 +
 subprojects/helper-to-tcg/tests/ldst.c        |   19 +
 subprojects/helper-to-tcg/tests/meson.build   |  148 ++
 .../tests/ref/18/call-to-declaration.c        |   73 +
 .../tests/ref/18/call-translation.c           |   29 +
 .../helper-to-tcg/tests/ref/18/cpustate.c     |   35 +
 .../tests/ref/18/forward-context.c            |   28 +
 subprojects/helper-to-tcg/tests/ref/18/ldst.c |   21 +
 .../helper-to-tcg/tests/ref/18/scalar.c       |   80 +
 .../tests/ref/18/user-pcrel-jump.c            |   32 +
 .../tests/ref/18/vector-layout-f16L.c         |  536 ++++++
 .../tests/ref/18/vector-layout-f16M.c         |  548 +++++++
 .../tests/ref/18/vector-layout-f32L.c         |  536 ++++++
 .../tests/ref/18/vector-layout-f32M.c         |  548 +++++++
 .../tests/ref/18/vector-layout-f64L.c         |  536 ++++++
 .../tests/ref/18/vector-layout-f64M.c         |  548 +++++++
 .../tests/ref/18/vector-layout-f8L.c          |  536 ++++++
 .../tests/ref/18/vector-layout-f8M.c          |  548 +++++++
 .../tests/ref/18/vector-layout-t16L.c         |  548 +++++++
 .../tests/ref/18/vector-layout-t16M.c         |  536 ++++++
 .../tests/ref/18/vector-layout-t32L.c         |  548 +++++++
 .../tests/ref/18/vector-layout-t32M.c         |  536 ++++++
 .../tests/ref/18/vector-layout-t64L.c         |  548 +++++++
 .../tests/ref/18/vector-layout-t64M.c         |  536 ++++++
 .../tests/ref/18/vector-layout-t8L.c          |  548 +++++++
 .../tests/ref/18/vector-layout-t8M.c          |  536 ++++++
 .../helper-to-tcg/tests/ref/18/vector.c       |   64 +
 subprojects/helper-to-tcg/tests/scalar.c      |   67 +
 .../helper-to-tcg/tests/user-pcrel-jump.c     |   30 +
 .../helper-to-tcg/tests/vector-layout.c       |   61 +
 subprojects/helper-to-tcg/tests/vector.c      |   51 +
 target/hexagon/cpu.h                          |    6 +-
 target/hexagon/gen_helper_funcs.py            |   17 +-
 target/hexagon/gen_helper_protos.py           |    2 +-
 target/hexagon/gen_idef_parser_funcs.py       |   16 +-
 target/hexagon/gen_tcg_funcs.py               |   17 +-
 target/hexagon/genptr.c                       |   10 +-
 target/hexagon/helper.h                       |    8 +
 target/hexagon/hex_common.py                  |  107 +-
 target/hexagon/meson.build                    |  156 +-
 target/hexagon/op_helper.c                    |   29 +-
 target/hexagon/translate.c                    |  223 +--
 target/hexagon/translate.h                    |    7 +-
 tcg/tcg-op-gvec.c                             |  289 +++-
 tcg/tcg.c                                     |   31 +
 tests/docker/dockerfiles/debian-llvm.docker   |   50 +
 tests/docker/test-helper-to-tcg               |   48 +
 104 files changed, 20527 insertions(+), 273 deletions(-)
 create mode 100644 include/tcg/tcg-global-mappings.h
 create mode 100644 subprojects/helper-to-tcg/README.md
 create mode 100755 subprojects/helper-to-tcg/get-llvm-ir.py
 create mode 100644 subprojects/helper-to-tcg/include/CmdLineCategories.hpp
 create mode 100644 subprojects/helper-to-tcg/include/Error.hpp
 create mode 100644 subprojects/helper-to-tcg/include/HelperName.hpp
 create mode 100644 subprojects/helper-to-tcg/include/LlvmCompat.hpp
 create mode 100644 subprojects/helper-to-tcg/include/MapAnnotationAnalysis.hpp
 create mode 100644 subprojects/helper-to-tcg/include/MapDebugInfoAnalysis.hpp
 create mode 100644 subprojects/helper-to-tcg/include/MapTcgGlobalAnalysis.hpp
 create mode 100644 subprojects/helper-to-tcg/include/PrepareForOptPass.hpp
 create mode 100644 subprojects/helper-to-tcg/include/PrepareForTcgPass.hpp
 create mode 100644 subprojects/helper-to-tcg/include/PseudoInst.hpp
 create mode 100644 subprojects/helper-to-tcg/include/PseudoInst.inc
 create mode 100644 subprojects/helper-to-tcg/include/TcgGenPass.hpp
 create mode 100644 subprojects/helper-to-tcg/include/TcgType.hpp
 create mode 100644 subprojects/helper-to-tcg/include/VectorLayout.hpp
 create mode 100644 subprojects/helper-to-tcg/meson.build
 create mode 100644 subprojects/helper-to-tcg/meson_options.txt
 create mode 100644 subprojects/helper-to-tcg/src/LlvmCompat.cpp
 create mode 100644 subprojects/helper-to-tcg/src/MapAnnotationAnalysis.cpp
 create mode 100644 subprojects/helper-to-tcg/src/MapDebugInfoAnalysis.cpp
 create mode 100644 subprojects/helper-to-tcg/src/MapTcgGlobalAnalysis.cpp
 create mode 100644 subprojects/helper-to-tcg/src/Pipeline.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.hpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.hpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/TransformGEPs.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/TransformGEPs.hpp
 create mode 100644 subprojects/helper-to-tcg/src/PseudoInst.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.hpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/MapArguments.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/MapConstantExpressions.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/MapTcgOperations.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/MapTemporaries.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/StringBuilder.hpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.hpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
 create mode 100644 subprojects/helper-to-tcg/tests/call-to-declaration.c
 create mode 100644 subprojects/helper-to-tcg/tests/call-translation.c
 create mode 100644 subprojects/helper-to-tcg/tests/cpustate.c
 create mode 100644 subprojects/helper-to-tcg/tests/forward-context.c
 create mode 100644 subprojects/helper-to-tcg/tests/ldst.c
 create mode 100644 subprojects/helper-to-tcg/tests/meson.build
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/call-to-declaration.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/call-translation.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/cpustate.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/forward-context.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/ldst.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/scalar.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/user-pcrel-jump.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f16M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f32M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f64M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-f8M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t16M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t32M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t64M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8L.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector-layout-t8M.c
 create mode 100644 subprojects/helper-to-tcg/tests/ref/18/vector.c
 create mode 100644 subprojects/helper-to-tcg/tests/scalar.c
 create mode 100644 subprojects/helper-to-tcg/tests/user-pcrel-jump.c
 create mode 100644 subprojects/helper-to-tcg/tests/vector-layout.c
 create mode 100644 subprojects/helper-to-tcg/tests/vector.c
 create mode 100644 tests/docker/dockerfiles/debian-llvm.docker
 create mode 100755 tests/docker/test-helper-to-tcg

-- 
2.52.0


