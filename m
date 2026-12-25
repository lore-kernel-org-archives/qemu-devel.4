Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8158606A31F
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0P+vfSJr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xh1Dy-0004rL-O7; Fri, 25 Dec 2026 04:04:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1Dx-0004qx-9c
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 04:04:29 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1Dv-0000nN-Nf
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 04:04:29 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f7a4fad4a4so12791745ad.1
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 01:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798189466; x=1798794266; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6c7nwJaSXaLzdaCHSar91Ui3p40cZyEltqp8j+O/hjU=;
 b=0P+vfSJruO4XI0KnJJ55E6RZmhTAM2RThT06i9g5rMIXkWWLocVzHy6alJLaNjaWpX
 j6dYwZLFd4/J9yRwWVa4SLw5jy5nu5htgNPGriBjs/kX2mAz7i1zvfq//woBD4eqTgmI
 bL4trkPuFNl/CI2Ceh1ez+fwIW8Bz9Ljsg+1A8k2aley5Qkj0EBLQjR1WN2nqGL5N1yC
 abqJPkUCcBULbc6yb/TSZ23+M5MeSFI6wmDVi9nKNC7eA2KcTBFk+vxsZFSCxcYz2pv3
 lNCMWF5rVABqWJq0msnHJMf9GoJvpuVNHfY7MF2e4ajINEUpom0NdF6iTlhOoJ307GwX
 yKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798189466; x=1798794266;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6c7nwJaSXaLzdaCHSar91Ui3p40cZyEltqp8j+O/hjU=;
 b=myCfI56Mo2JHBWHzovICHzqP9nqj43WEIBJeaqvG0da8kA5M6uGA178weWo2f2CmR+
 adU1qVb76lzue5VX5ickMf8XepZr6vG4xJXKhzjEkpUZe5Iidvai+cRl7Qd24lYDgiLX
 jK8laNx0Pytm02BXzaqt3F4L7Oozfk6Ych6BgGcyzy0Ii0XY+HwLpoXTp2LO3jVC9VDw
 V/bMlS1d9NhLL495MH3C0RDWfDuagYP4Yp0ByelxPFreDEfszvpeFS1L+m0jaZKXOUTQ
 v7A4NY+Hyge3FFJCnG5zpRsn11wVgvTZsnwUWTbdVCEzaMsaerEwk+cgefeI10/6VGz3
 ypxQ==
X-Gm-Message-State: AB4q+uH+oFRIgHvr1qhnFMA96w2xXSVtuTFjJy65t6lsDlD78hpV/xej
 EVx96h1jKcJ4j8ONDBgyketfjL1UEoNROqzbw8/WncoANcvJnbU3I59Z
X-Gm-Gg: AZFdTZdqr7ks6C7xFSDh0sENKUW2HuxJPMgUB8N3lB2EHIviNgAIj5ydaC5MCpRghAS
 cuhj4I9C4DCbmP8VEmOddV04we0veWrW9mel4QYtZ1BAPCYan+tPYPCekaR305j5wYqifbh5FGq
 qpIH/VwhwBI7j/r3nPZvwWNGJyg0uL9sF4LLlhdHUgrCArfCM6GXGSDSCTGrf0RcTZ5PW1ZRNOk
 8Dq+CXH45n53lOaO/RAfLcYlE/HhlnfLH2l40VCxpcvIdkOz7Jtn0RcNAnDMXyYINJoCBCkroTC
 WE6opAXCdPhSatvyVsdbX2D2LQnZs78eCuue3iAumxqPQhyQs60RROuuvoW1e/0kW6Z5AvfqqV0
 grQDujzBOZ1bneYCggXOHT80R8wVoG7nm6hRkcbo3WM6UjgQ3M9bap48WTzWUXLlAWgmT8TVVJx
 meOvvFLbO2LzRAA4gP13460Lpha7KxCjfXH6icxsFxGK7L1yDardYMCBxp2/lwx6O4EDqiWKgiW
 IfEOgkFOsiZppQl0JT1qcbZg0DcHyXmmXdZO1rnmhUk8ew3OftFrK8SqLNga4kuUG8lY7SGgR9/
 L29oEegW2g5R9kaPvSHFzL+R6XiwSGelexwp/8Oyz+cnZgw=
X-Received: by 2002:a17:903:1a6b:b0:2f7:273a:1417 with SMTP id
 d9443c01a7336-2f772282093mr72696255ad.42.1798189466007; 
 Fri, 25 Dec 2026 01:04:26 -0800 (PST)
Received: from [127.0.1.1] ([14.19.20.83]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm104877205ad.57.2026.12.25.01.04.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:04:24 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Subject: [PATCH 0/4] tcg, target/riscv: Add gvec support for vector-scalar
 min/max
Date: Fri, 25 Dec 2026 17:04:14 +0800
Message-Id: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI4xLmsC/x3MSwrDMAxF0a0EjStoDHY/WykdKI6caBC3SMEEQ
 vYetZMHZ/DuDsYqbPDsdlBuYvKpjv7SQZ6pTowyuiFcQ+pDiFiYVmyLVB/acGqc8THGG1NM95I
 I/PlVLrL9q6+3eyBjHJRqnn+thWxlheM4AeZ4FLd+AAAA
X-Change-ID: 20261225-feat-vmin-vmax-gvec-9d57ea568f6a
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189459; l=2076;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=jRtuqGO1sF/103eXsXF4zHD1e+DMhOwTtb4DXD5Q5bk=;
 b=M/pfWvPuzy842akZBpsTpHi5LuIZzM8y05r6n5d5F84wttaGFNtKQyA75V3BiVsVyk1iTDuVM
 LjHBUHLlSxWANxtFnmdVQXpEL4oltRjtY+nRw365lstRKBeBKHNtgsF
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds gvec support for vector-scalar min/max operations.

Patch 1 moves the gvec min/max opcode lists to file scope so that
the vector-vector and vector-scalar forms of each operation can
share the same opcode list.

Patches 2 and 3 introduce signed and unsigned vector-scalar min and
max operations in gvec, respectively.

Patch 4 uses these operations to optimize the RVV instructions
vmin.vx, vminu.vx, vmax.vx and vmaxu.vx.

Some tests:

Host: AMD Ryzen AI 9 H 365 (x86_64)
Guest: riscv64-linux-user

Microbenchmark (vector-scalar min/max, VLEN=128/256)
VLEN  LMUL   vmin.vx  vminu.vx  vmax.vx  vmaxu.vx
--------------------------------------------------
 128   m1      1.31x     1.31x    1.29x     1.30x
 128   m2      1.48x     1.48x    1.47x     1.47x
 128   m4      1.77x     1.76x    1.78x     1.78x
 128   m8      2.27x     2.38x    2.27x     2.28x
 256   m1      1.49x     1.47x    1.49x     1.47x
 256   m2      1.76x     1.77x    1.79x     1.77x
 256   m4      2.24x     2.25x    2.28x     2.28x
 256   m8      1.94x     2.00x    1.93x     2.03x

Each entry represents the median speedup across SEW of
8, 16, 32 and 64 bits.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
WX Chen (4):
      tcg: move gvec min/max opcode lists to file scope
      tcg: introduce signed and unsigned vector-scalar min operations in gvec
      tcg: introduce signed and unsigned vector-scalar max operations in gvec
      target/riscv: use gvec for RVV vmin.vx, vminu.vx, vmax.vx and vmaxu.vx

 accel/tcg/tcg-runtime-gvec.c                |  34 +++++
 accel/tcg/tcg-runtime.h                     |  20 +++
 include/tcg/tcg-op-gvec-common.h            |   9 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc |   9 +-
 tcg/tcg-op-gvec.c                           | 192 +++++++++++++++++++++++++---
 5 files changed, 240 insertions(+), 24 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261225-feat-vmin-vmax-gvec-9d57ea568f6a

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


