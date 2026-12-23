Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7C3606A334
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZj9kYpe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZodiP+A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIoJ-0002fE-HM; Wed, 23 Dec 2026 04:39:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoI-0002ey-1J
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoF-0001Hc-Rl
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:01 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN8m2xB3175005
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=kx0+dbUUUaD
 Tl7KR/lgSjpV+TND/e7vt6Lnwrbx1IMg=; b=gZj9kYpeWcd2Jte0tCvLxA74Tga
 aUHA2S1GOUGdRe/I2vu1l/QE6rnL53ZXtK9dEYETB2AasuIMSiKInwvSOUnHmzPx
 tGtrE9Z17ZyryIEuOiCs8NnCAhJeao30g0vUMcvxHFFsWlQf5Ijelajgt7u0dcxz
 gf9aQZmjGaTfG9t0JpNXkpgxe0OCqAus3q0URTk1C+gbSFqiBfQIOUMXgDm0lIzL
 ZL3uEsRz7EjwCXaF9Tz9MGsxOZToiwJtd4hfIhQ8ewzX/rVDjTopOetXdUvMmbYq
 aXY0QIgJRxrjHn1YkHbb6pCPSw0HJfnFv39ugFYhvii2WIFrq23Syufo9Mg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yr6c9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953fd87160fso78287385a.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018737; x=1798623537; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kx0+dbUUUaDTl7KR/lgSjpV+TND/e7vt6Lnwrbx1IMg=;
 b=WZodiP+AztIVR3CS01yAnU4x/ZzTW+FnGRDDw8XHZbxOw83G35ulj6J+aYyPquQ6JQ
 GLg+spamTdlb52rigtGJAPTnTKJjTF9oXzDn+f+BJDZ6L6U8+JYmi1vuPa6D0HoMAFAb
 gvDtMgtPoxPoZIPbt9zP7vKum7XY82GCGwhAT/jj5t+8kA9OJF7tYVKVLuFrGEDjoPib
 0whzjmevrYtvmFGNwdlmcT/qQr8IAUBx3vD4K5tvKoFJjD+hTjfyBneIcGIXUX2dpOXl
 HK0UYYSxE9SeUbuqjpdGQu2qf6VfHJcjXYWnfnHuy4qSIuEL1DgZAcbRzHBOuHDLPD3A
 xuug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018737; x=1798623537;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kx0+dbUUUaDTl7KR/lgSjpV+TND/e7vt6Lnwrbx1IMg=;
 b=tlw93W2zCqdW990KI3cQAjR05kzyOPFTqHxSVZ0fIcj+iQxOLt2O9/xUfUyYoGkG8B
 SEQpSjqRcXxHDJ7hPBqo73aV+7nX7KlYDzE5RxPlx0pYtSZV/aTEnZaNU/6+Le/Jsa4P
 AH4sOuMBbPOvvSVTzAL2Q4yZZC0bf68Lhteach7DVfZ3zmhIHqdcE8BPXLXfdMLDVpbB
 7HFM5r1vHiSzIS1sflRzfvFiBZRQGjFFzlVLYZQpXmmEwW3pIIneyGJNrtK7oLN7EHNL
 lVkGyARTs880bgmNOi2XTv4k+pF6MHw0AWeLCFcUTjQ9bfyVcjLur5JRc5euTp6keGVT
 GYDg==
X-Gm-Message-State: AB4q+uHrLpNuq8iTdD/UnHfXD2oJJ4tWTtZXfR5HRCYXO6qUe61w/ObO
 Q8T8S/UMoLT60+NEzFE/2aREhk0pYGZfFGPQcKFCcm0PDVGCDfzU353A5Uzvl380gyTeFQ0Pu8w
 nT6qg+xYeJX/3kqJ+Ul6eTQig/UT1Mc4S+ZZs85B4Kj5DfUff/cGaDoE12xC6ecW0Aw==
X-Gm-Gg: AZFdTZeuec6UhjGpk0BIEPRFYANFUc2DRzsOtqpSgasM8yoJW+VUsLqrS/QwXOErUNI
 Cgu7lesGN0AK7LnX3G32fD7LeYB7VlN2MHPf21gAvh8EfRHhN8FBIJwuPiZzj1HuD6u3nX4+Qdb
 0QJOizNF9t5yyuWFRkxl8IkJDKY8GVW/JJlZ47OEJCHaRenettvarTMBV5uvsZK8xftvNk2PM18
 8zfs059Al0FVkU5LDIoaMVF+Sk6Ax4QSLYPbJkLgJfArxir22+XY7M+BNx4F7QEpHOATvt68HWP
 aQH9KofLASQEGeoz3Om8o24deV+6PyNdbhHd25/z6+Qn/JtNyyy/KmKYYn+m8/16IHzk7ZkXw0X
 WKs/GCcdladx0mUKHpDb8Oij1a4HKMxPAQQEjbDlvuUKP7GIuMHm8/T0ZSX6oMJFoyRR0mIde2V
 3Pw90B11mKxvdKxIB9kpg=
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id
 af79cd13be357-9562b5548f1mr951442685a.27.1798018737358; 
 Wed, 23 Dec 2026 01:38:57 -0800 (PST)
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id
 af79cd13be357-9562b5548f1mr951438585a.27.1798018736797; 
 Wed, 23 Dec 2026 01:38:56 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:56 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 11/12] target/riscv: fix mstateen0/hstateen0/mstateen rv32
 masks
Date: Wed, 23 Dec 2026 06:38:22 -0300
Message-ID: <20261223093824.55556-12-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 5dIBOc-rehg5CjU3-wIT9ZTk4AvNgkAW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX6Fh47AzaLI7r
 RwoNUBbWLvBEPGOFy4kIBMCiiGPLc+SCif6a44TRa2omCY58xE/mD2hQIPBU+mSSMjH5PrYdVpU
 etqkipxukA/N1BbJxUhXSFVAr2MqvoGe0LYjl96K/ZHmtmAXmA1QKA0L8fWrxJCnawIIQwZrBvN
 NH6E5ptBS1CSlU5GxUaytJ7bU4ZdRV/r4h8xdmAIZVH7M7rU8Fa60xSNGnEtjVSBU2/X+VJsJKG
 /vgtBO3MT22VPofIKi0UrXt8wFwBIsy5RmxDKgTTTIG6ZBFWNfNxe/hPVNjexy+6xMJGRqCSVjf
 yBSyvLqxDfzHb8x6Hju4rNfy8GtMTwVOBG8w9W2eJ4HonlnVRCph08lU3MECn2SqXDomSWT7pBI
 Nq8gEnLTiqrXvWLIeRMDNZqgTlPNjsIBP69gIVJPhcB38rcHhkgC+WiT+y/Is9mpw83s+fXG0xX
 Pbf8h9sl9j4YO9bTfRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX9nLOZn+ssQUL
 SsjYTAeAJSf/4F0kwAZB+MdgybPkfSra+EL7cWMI9pZJh+//7ERvp7XwT98y/0bKSEX8ElQg3nP
 rdv6T1vF2sJht8GbYZL4Lmxj3lcBqjU=
X-Proofpoint-ORIG-GUID: 5dIBOc-rehg5CjU3-wIT9ZTk4AvNgkAW
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2b96b2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=RVo9yXnw4VHDGWvViMgA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For mstateen0/hstateen0: SMSTATEEN_STATEEN (63) and SMSTATEEN0_HSENVCFG (62)
are not writable when running rv32: the higher 32 bits are supposed to
be written by mstateen0h/hstateen0h.

And, in regular mstateen with rv32, we cannot write the higher 32 bits since they are
supposed to be written via mstateenh.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4611
Fixes: 3bee0e40106d ("target/riscv: Add smstateen support")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c                       | 14 +++-
 tests/tcg/riscv32/system/meson.build         |  5 ++
 tests/tcg/riscv32/test-mstateenh-hstateenh.S | 74 ++++++++++++++++++++
 3 files changed, 91 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv32/test-mstateenh-hstateenh.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 39014963f5..95769c5057 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3887,6 +3887,11 @@ static RISCVException write_mstateen(CPURISCVState *env, int csrno,
 {
     uint64_t *reg;
 
+    /* Higher 32 bits are written via mstateenh.  */
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        wr_mask &= MAKE_64BIT_MASK(0, 32);
+    }
+
     reg = &env->mstateen[csrno - CSR_MSTATEEN0];
     *reg = (*reg & ~wr_mask) | (new_val & wr_mask);
 
@@ -3896,12 +3901,15 @@ static RISCVException write_mstateen(CPURISCVState *env, int csrno,
 static RISCVException write_mstateen0(CPURISCVState *env, int csrno,
                                       target_ulong new_val, uintptr_t ra)
 {
-    uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+    uint64_t wr_mask = 0;
+
     if (!riscv_has_ext(env, RVF)) {
         wr_mask |= SMSTATEEN0_FCSR;
     }
 
     if (riscv_cpu_mxl(env) == MXL_RV64) {
+        wr_mask |= SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+
         if (riscv_cpu_cfg(env)->ext_smaia ||
             riscv_cpu_cfg(env)->ext_smcsrind) {
             wr_mask |= SMSTATEEN0_SVSLCT;
@@ -4014,13 +4022,15 @@ static RISCVException write_hstateen(CPURISCVState *env, int csrno,
 static RISCVException write_hstateen0(CPURISCVState *env, int csrno,
                                       target_ulong new_val, uintptr_t ra)
 {
-    uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+    uint64_t wr_mask = 0;
 
     if (!riscv_has_ext(env, RVF)) {
         wr_mask |= SMSTATEEN0_FCSR;
     }
 
     if (riscv_cpu_mxl(env) == MXL_RV64) {
+        wr_mask |= SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
+
         if (riscv_cpu_cfg(env)->ext_ssaia ||
             riscv_cpu_cfg(env)->ext_sscsrind) {
             wr_mask |= SMSTATEEN0_SVSLCT;
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 44388af101..c51d6c7320 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -57,6 +57,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'rv32,zkr=true', qemu_args],
   },
+
+  'test-mstateenh-hstateenh.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max,smpmpmt=off,pmu-mask=0xfffffff8,smdbltrp=on,ssdbltrp=on', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv32' in emulators
diff --git a/tests/tcg/riscv32/test-mstateenh-hstateenh.S b/tests/tcg/riscv32/test-mstateenh-hstateenh.S
new file mode 100644
index 0000000000..fbaea65000
--- /dev/null
+++ b/tests/tcg/riscv32/test-mstateenh-hstateenh.S
@@ -0,0 +1,74 @@
+/*
+ * Test if we're not clearing upper bits from mstateen0h and
+ * hstateen0h by writing mstateen0/hstateen0.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option	norvc
+
+	.text
+	.global	_start
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* SE0 (bit 63) | ENVCFG (bit 62) */
+	li	t0, 0xc0000000
+	csrw	mstateen0h, t0
+	csrw	hstateen0h, t0
+
+	/* SE0 (bit 63) */
+	li	t2, 0x80000000
+	csrw	mstateen1h, t2
+
+	/* mstateen0/hstateen0 bit 2 (JVT) */
+	li	t1, 4
+	csrs	mstateen0, t1
+	csrs	hstateen0, t1
+
+	/*
+	 * This will wipe out mstateen1h if we're not
+	 * handling the wr_mask for mstateen1 correctly.
+	 */
+	csrs	mstateen1, zero
+
+	csrr	t3, mstateen1
+	csrw	mstateen1, t3
+
+	csrr	s1, mstateen0h
+	csrr	s2, hstateen0h
+	csrr	s3, mstateen1h
+
+	li	a0, 1
+	csrr	s1, mstateen0h
+	bne	s1, t0, _fail
+
+	li	a0, 2
+	csrr	s2, hstateen0h
+	bne	s2, t0, _fail
+
+	li	a0, 3
+	csrr	s3, mstateen1h
+	bne	s3, t2, _fail
+
+	li	a0, 0
+	j	_pass
+
+trap:
+	li	a0, 4
+	j	_fail
+
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
-- 
2.43.0


