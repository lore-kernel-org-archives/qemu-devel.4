Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD303606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X/3cZlJ7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxds-0002hi-8G; Tue, 22 Dec 2026 06:02:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdN-000298-MG
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:27 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdB-0005fx-6q
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:16 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-33fb4680717so1655735eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937323; x=1798542123; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=80y5PTjWhpH38x/tPP8zCp9Uzv/6MiqbXaxip8fLDyg=;
 b=X/3cZlJ7+UOFELE/OUkGqtgRhGElAzmnxQtM8Snc88v3WJtxN0bpsQXIPYPZkPVYEW
 GCjko+t8bt4obYQjczSeTllyIkQ3E/3S5ZyasNVlYEotbb1FV8GXNTC2H9HcMBlUUvAD
 /gXooOzzWQa+8t6AvmpWKWN/2CDeOubvZ1b0T/eMOboOoN9X3VZbu7XtLDq1C4wFpd6k
 c6WRw3QEcNXmwxTVsA3M+whpgRRCC9AKoX84P5Vhoc2AAnHCvZfu56GfIpTqNYAHnN7z
 8PUirGTm6hSg90thmFIbmqeqZpVbbi6+l7BmrIbd09A3Rnnavm70ePgn4DI8b0WSGK65
 QIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937323; x=1798542123;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=80y5PTjWhpH38x/tPP8zCp9Uzv/6MiqbXaxip8fLDyg=;
 b=i4bWHrvOBVcyyixgczaPhRUQ32CF7h4FsP2ZZpgsjQ8KDQ2c9f1Ect3vYMt+srxT01
 DTwfrteEgs7vtTEjyuFLu7a0BzB9thB+mRtxkAQO6cKOi8Z1XHYuHsj6N8OVmULGnaUJ
 c/NEI2SufnTgOtwhC0TfuALVUmKqUj8ouZdQ2F9TVdYA5UHyvA2EuZPcNn1NccvSiaW0
 uBBxGJeHuL7hZUdLTa8mr63UYtMkr+iz68hJGSrZDoQkFv2HNvvVp4EyUJm2V+9W4Q2N
 CfzPiXKpRq8tMy7ghUlWNAqpCmShitBhmSIEvou/wI8sY+xPm5TFrY9uS/vhLlgYdzCr
 J3DQ==
X-Gm-Message-State: AB4q+uEU8gMxFD5h/aQacPP1Mc+jwAA8THeKryY5cl5XkfnBFVR4AXbF
 EusfmS7BtUKSr4DAQ3Y/BCHR3r2p3xIZUY1CtEuGR7JiRwoZZZerJsdCKepkyEPX4D4j1qp7Inx
 xp0iMFTE=
X-Gm-Gg: AZFdTZdAnNYHN4apM30SG16D2DggcKcr5PqezckkfQL2eP0x8usKRhbQNR++ShCno1N
 MRJ9FkL0ZxL+aC8QykoDVw2YReRvWY2U5Z6Ck9n3/g5a805S/QLLq7n3p7BrcS5wYeTnaLtZltK
 dr+AYJuDioYUE4irCxYx/0CI2v+VJquexGFwmnpqKFw3R53QUg88W6DadjESJfl4dJDh9LK0nwg
 ABAD4nlUYlCx1I3Buo1xGQhNXtxH7GpSLwmdmfj0YM9bKvBq8ud1bsrPT9R+yHN0sscK05XcLqI
 +qhLCq/f45tF19Oqm3VcEfv8EYBbcAt8Kd0lT7zlp0KpuFHMin3+3UPXVY3BJc5xfJrcOTieUZ5
 OcDJLx/kaz8EtdTic+jP+AAisNJVnPIbPzFhGjNYwBuTZyMYrGxHRJU6rjB8G31UGfFz6NjV+/a
 cuxFPQx9n4Zz2rSLQF/1YUwFYmKMFarsRhpU49ZNKGlXAGNBK+2ZNcY9uHVtGUtK/BSEsg3smt/
 ThewAM725xDxjazKHHKm1duR7gwgLkoAOcG/Han+DtXQs6qlE9fzk8ij2d5KYJ6+jFVZeAowLPD
 faAmKih5SoDfKjgGgEur6xQbjmZC+2wRQ+t+45WjfszIGcLBQWmry6I=
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id
 5a478bee46e88-38b27aa668cmr2350343eec.26.1797937322542; 
 Tue, 22 Dec 2026 03:02:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 05/52] hw/core/cpu: Remove exec/breakpoint.h include
Date: Tue, 22 Dec 2026 22:00:48 +1100
Message-ID: <20261222110135.3769238-6-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is no longer required in the generic header.  Add includes
where required elsewhere in the code base.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h     | 1 -
 accel/tcg/tcg-accel-ops.c | 1 +
 cpu-common.c              | 1 +
 gdbstub/system.c          | 1 +
 gdbstub/user.c            | 1 +
 target/i386/kvm/kvm.c     | 1 +
 target/ppc/kvm.c          | 1 +
 target/s390x/kvm/kvm.c    | 1 +
 target/xtensa/helper.c    | 1 +
 9 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index dd0648d67b..cb869595ca 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -22,7 +22,6 @@
 
 #include "hw/core/qdev.h"
 #include "disas/dis-asm.h"
-#include "exec/breakpoint.h"
 #include "exec/hwaddr.h"
 #include "exec/vaddr.h"
 #include "exec/memattrs.h"
diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index f952a7e289..c78fba3dad 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -31,6 +31,7 @@
 #include "accel/tcg/cpu-loop.h"
 #include "system/tcg.h"
 #include "system/replay.h"
+#include "exec/breakpoint.h"
 #include "exec/icount.h"
 #include "qemu/main-loop.h"
 #include "qemu/guest-random.h"
diff --git a/cpu-common.c b/cpu-common.c
index ba2676cbad..af64bb1126 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -20,6 +20,7 @@
 #include "qemu/osdep.h"
 #include "qemu/main-loop.h"
 #include "exec/cpu-common.h"
+#include "exec/breakpoint.h"
 #include "hw/core/cpu.h"
 #include "qemu/lockable.h"
 #include "trace/trace-root.h"
diff --git a/gdbstub/system.c b/gdbstub/system.c
index 8a1cdb11db..15484dee0b 100644
--- a/gdbstub/system.c
+++ b/gdbstub/system.c
@@ -15,6 +15,7 @@
 #include "qemu/error-report.h"
 #include "qemu/cutils.h"
 #include "exec/gdbstub.h"
+#include "exec/breakpoint.h"
 #include "gdbstub/syscalls.h"
 #include "gdbstub/commands.h"
 #include "exec/hwaddr.h"
diff --git a/gdbstub/user.c b/gdbstub/user.c
index 6526200a36..62dffa74ba 100644
--- a/gdbstub/user.c
+++ b/gdbstub/user.c
@@ -14,6 +14,7 @@
 #include "qemu/cutils.h"
 #include "qemu/sockets.h"
 #include "qapi/error.h"
+#include "exec/breakpoint.h"
 #include "exec/hwaddr.h"
 #include "exec/gdbstub.h"
 #include "gdbstub/commands.h"
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..4963e83e41 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -70,6 +70,7 @@
 #include "hw/pci/msi.h"
 #include "hw/pci/msix.h"
 #include "migration/blocker.h"
+#include "exec/breakpoint.h"
 #include "exec/memattrs.h"
 #include "exec/target_page.h"
 #include "trace.h"
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index 626175ec77..d30c91ac2d 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -40,6 +40,7 @@
 #include "system/watchdog.h"
 #include "trace.h"
 #include "gdbstub/enums.h"
+#include "exec/breakpoint.h"
 #include "exec/memattrs.h"
 #include "system/ramblock.h"
 #include "system/hostmem.h"
diff --git a/target/s390x/kvm/kvm.c b/target/s390x/kvm/kvm.c
index 76dd1e67c0..f2917b9007 100644
--- a/target/s390x/kvm/kvm.c
+++ b/target/s390x/kvm/kvm.c
@@ -48,6 +48,7 @@
 #include "hw/s390x/s390-pci-bus.h"
 #include "hw/s390x/ipl.h"
 #include "hw/s390x/ebcdic.h"
+#include "exec/breakpoint.h"
 #include "exec/memattrs.h"
 #include "hw/s390x/s390-virtio-ccw.h"
 #include "hw/s390x/s390-hypercall.h"
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 5a0e865514..0db5502287 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -30,6 +30,7 @@
 #include "cpu.h"
 #include "exec/cputlb.h"
 #include "exec/target_page.h"
+#include "exec/breakpoint.h"
 #include "gdbstub/helpers.h"
 #include "exec/helper-proto.h"
 #include "accel/tcg/cpu-loop.h"
-- 
2.53.0


