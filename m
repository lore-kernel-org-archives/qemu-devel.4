Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C2C606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=r6klP94Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=VIPlY18F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=Vsoz7KO8PtOc0ePqD+vHS4VGMUiuk4Px5YIprSTIuPc=; b=r6klP94Qj9zkQaS/78segW
	BVC1CIqnwy17er+F3TV5gOHrOTswoUVWFdJ3oKG9gOP5esf2W9XoGJgXIbPnBcjk+UjG4d3wdK8z0
	J77N5ImI6QW0LeQVXvuj9xYY75lydmLN6JOqYLdcHr7PkaHwOsi4rzaqjm6YzS5gTabo9rkYuj8CA
	RWOeV557hBRzTC3X9ZC8KEYRAmZRj3DRs0M7kNCa9lesd7xtvm1FpMS9WNF0p01w7QWJ1bBIZhs6L
	Rd8Si10x3rhIl7m3rl7M0gzRnJxbZyb/j4xTorCGg1T5Bi01beMVmkYAQCHaTt3ju56mz//5aLUWO
	ckcHV5cNIFZw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwg-0006Ko-95; Tue, 29 Dec 2026 13:29:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvj-0004yB-MA
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:22 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibve-0004HX-Tt
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=Vsoz7KO8PtOc0ePqD+vHS4VGMUiuk4Px5YIprSTIuPc=; b=VIPlY18FZVuRgPU
 KxduEoRPV6K+sjkYb1PskzvrC/vOeyOP54WTiVFTRn004PvfEMTqXl+1m6D5Fm3xZfhtM/ogD4OSN
 CUks6reZ5Pg10S2VIbmQs2PFrrTxhcxmQN7rahsA6epRzbrbKzlztF4qfHAvK3WOad57xFkAuydFs
 6U=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 42/56] test: helper-to-tcg docker tests
Date: Tue, 29 Dec 2026 19:32:57 +0100
Message-ID: <20261229183312.27880-43-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds a docker container with LLVM versions 18-23 and a docker test for
building helper-to-tcg and running end-to-end tests along with running
check-tcg, for testing targets such as Hexagon.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 tests/docker/dockerfiles/debian-llvm.docker | 50 +++++++++++++++++++++
 tests/docker/test-helper-to-tcg             | 48 ++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 tests/docker/dockerfiles/debian-llvm.docker
 create mode 100755 tests/docker/test-helper-to-tcg

diff --git a/tests/docker/dockerfiles/debian-llvm.docker b/tests/docker/dockerfiles/debian-llvm.docker
new file mode 100644
index 0000000000..ca6dc45c21
--- /dev/null
+++ b/tests/docker/dockerfiles/debian-llvm.docker
@@ -0,0 +1,50 @@
+FROM docker.io/library/debian:13-slim
+
+RUN apt update && \
+    DEBIAN_FRONTEND=noninteractive apt install -yy eatmydata && \
+    DEBIAN_FRONTEND=noninteractive eatmydata \
+    apt install -y --no-install-recommends \
+        bison \
+        bzip2 \
+        ca-certificates \
+        flex \
+        gawk \
+        libfdt-dev \
+        libmpc-dev \
+        libmpfr-dev \
+        libglib2.0-dev \
+        libpixman-1-dev \
+        make \
+        ninja-build \
+        rsync \
+        pkgconf \
+        wget \
+        lsb-release \
+        gnupg \
+        meson \
+        python3-pip \
+        python3-setuptools \
+        python3-venv \
+        python3-wheel
+
+ENV DEF_TARGET_LIST=hexagon-linux-user
+
+# Debian 13 has LLVM 18 and 19 in its' repositories.
+RUN DEBIAN_FRONTEND=noninteractive eatmydata \
+    apt install -y --no-install-recommends \
+        clang-18 llvm-18-dev \
+        clang-19 llvm-19-dev
+
+# Use apt.llvm.org for LLVM 20+.
+RUN wget https://apt.llvm.org/llvm.sh && chmod +x llvm.sh
+RUN ./llvm.sh 20 all
+RUN ./llvm.sh 21 all
+RUN ./llvm.sh 22 all
+RUN ./llvm.sh 23 all
+
+ENV TOOLCHAIN_RELEASE=22.1.8
+ENV TOOLCHAIN_URL=https://artifacts.codelinaro.org/artifactory/codelinaro-toolchain-for-hexagon/${TOOLCHAIN_RELEASE}________/hexagon-debs-${TOOLCHAIN_RELEASE}________.tar.gz
+RUN mkdir -p /tmp/hexagon-debs && \
+    wget -qO- "$TOOLCHAIN_URL" | tar -xzC /tmp/hexagon-debs && \
+    DEBIAN_FRONTEND=noninteractive apt-get install -y /tmp/hexagon-debs/*.deb && \
+    rm -rf /tmp/hexagon-debs
diff --git a/tests/docker/test-helper-to-tcg b/tests/docker/test-helper-to-tcg
new file mode 100755
index 0000000000..60ea4ea066
--- /dev/null
+++ b/tests/docker/test-helper-to-tcg
@@ -0,0 +1,48 @@
+#!/bin/bash -e
+#
+# Run helper-to-tcg end-to-end tests, along with check-tcg for
+# selected targets.
+#
+# Copyright (c) 2026 rev.ng Labs Srl.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+. common.rc
+
+TEST_COMMAND=""
+TARGET_LIST=""
+
+cd "$BUILD_DIR"
+
+# Checks helper-to-tcg builds and passes unit tests
+# for targetted LLVM versions.  Run meson from QEMU source so helper-to-tcg tests can find
+# `tcg-global-mappings.h`.
+for version in {18..23}; do
+    llvm_config=llvm-config-${version}
+    build_dir="${BUILD_DIR}/build-helper-to-tcg-${version}"
+    cxx=$(${llvm_config} --bindir)/clang++
+    [ ! -d ${build_dir} ] && mkdir ${build_dir}
+    CXX=${cxx} meson setup ${build_dir} ${QEMU_SRC}/subprojects/helper-to-tcg -Dllvm_config_path=${llvm_config}
+    meson compile -C ${build_dir}
+    meson test -C ${build_dir} --suite 'helper-to-tcg:helper-to-tcg'
+done
+
+# Runs check-tcg for all LLVM versions
+llvm_config_main=llvm-config-18
+bin_main=$(${llvm_config_main} --bindir)
+for version in {18..23}; do
+    llvm_config=llvm-config-${version}
+    build_dir=build-qemu-${version}
+    bin=$(${llvm_config} --bindir)
+    cxx=${bin}/clang++
+    cc=${bin}/clang
+    [ ! -d ${build_dir} ] && mkdir ${build_dir}
+
+    pushd ${build_dir}
+
+    TARGET_LIST=${TARGET_LIST:-$DEF_TARGET_LIST} \
+    build_qemu "--cc=${cc} --cxx=${cxx} -Dhelper-to-tcg:llvm_config_path=${llvm_config} --enable-debug-tcg"
+    check_qemu check-tcg
+
+    popd
+done
-- 
2.52.0


