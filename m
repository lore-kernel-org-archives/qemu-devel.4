Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DB1606A33E
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ll/MNA8Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2E5pdXX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIo6-0002ZE-4N; Wed, 23 Dec 2026 04:38:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo4-0002Ya-Qv
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:48 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo2-0001Ev-TC
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:48 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN92vI11792874
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=9Px178I8jvO
 uO/ZLQ+M3N6IOGNXwrO9HZD15wPYVCgk=; b=ll/MNA8Z9JT1k8UmSk5/LML8Bs+
 XPkCX9j4x/B8X1R45aTnAR+XDQRoVk9jvClCuCILYa1C+ZzE+yGsSZnlsmqes07x
 cLUBJvmjZbR1zxYnuimBoVCn4FTwXZPWymbo477Ir+Wt9AXy7oo56NUANGUN7hPY
 95ub0pPrwTeQdx05iH0/levwSGTQSRzsaiK2DlDtdd7zEWpPMUJIdbEGeR+lJiP6
 pDHgoElszD8Xa83ouL7eXtNJYzt4ic+DNJLk00bekoyCmHbGG07nF/PLUmhO3vKT
 NBQ7ShzEinIvMISSVy+x7mkJTCVz3ko7jgVXWTWlcGmNrAdA+g2dSEOQzMg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax84ak-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953fd87160fso78265885a.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018725; x=1798623525; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Px178I8jvOuO/ZLQ+M3N6IOGNXwrO9HZD15wPYVCgk=;
 b=V2E5pdXXum/DF+puaRc0HqIHFGUMJ7pj8rYdv2Z231Z7WcIDdODoT4TLGjA4C8A+ly
 /FNZrK+8oa3KJ0TsdZicYd7fRZ0qF7nXT5HKQ4xhtAOwFiXYRN3CwT5Z8xzM6sXK6Upl
 QXnOQAMn01ywga5k14hb7pmkSWiCdvNTdNKPLZlzuZhfZ0rtQQxTKS7GYCEx4bOb4rtH
 WWsFRTPDxrpqL26NjjbZKyqn1C3c6AHNA4sgd7RPlgSPAVNSRykm6ohDKwMT5mfDya1w
 OOCge/H9/iYxN7k5tbFrPhespI66a79gJDhBXdfnZelcibz00BN/+YrBP/nsFFzvu6fG
 dkgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018725; x=1798623525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9Px178I8jvOuO/ZLQ+M3N6IOGNXwrO9HZD15wPYVCgk=;
 b=aPS7DsgD+f8s8ZWCY5835+eVaMxWL5xbdOBTns7PzA98t7ViY0YoSccX3QIkWFaRVp
 c6bg/2Nrrkz0HTJtT6Gy2x0ErOSg6uhY+j7gou1kohN8Dr/JNjSSgPNcju2qO+9lQMNM
 8WGZzVPsTVV9ExS87b1GrhY0/3qB3K3nGAQSD4HMdT5lOsB+faChZoWYthI4HDC+keVF
 yRJMTnJTYPKNXPA6ygkqB8lYQofB9dzcvPzokWwW11IE/9EbSIoIygv+yJd+ndnS8RaX
 eSIjus0H+Y0rTphgRdtIuSiqZQXaXLQxJQPyIPtj4bOit8hL1eJsyso2Q9NiqO7b3Hkl
 w+xA==
X-Gm-Message-State: AB4q+uHZeWibfTbDifVpjjfy8229V1drBzV5dWQhA0Byzw0FfrSj7INn
 wdUTLbAd86sbPmXbxq0oYx7PSQDKav5zKSXqyocQTLSe33AxAPmMTScnfd7cOa2S6t71I/LZlhl
 THg90aGHT7D0b1k1iurMUqK+3cIBsih3vieVLQ1zBucSHHrIb8bmmc5/fSS1pbc47WA==
X-Gm-Gg: AZFdTZdy3sIsUNhlTel01zHRPrg0PF61QLF+/eXpKhZNkZdqvQedrs8PWk5/K2pvrsM
 zYt8eNruNhzMwG64pUNIGVDhhUBV/8mN8X/7lFpzIM1JMS65hh7J/MlefxgJJ6U/B5Jp0i93FsB
 FuUof1LR+GB1YL3imkpaBCqSI3k/fhFEfDw0T04Lr/TtuBdKGu6eq26Mp2w+Xmd58E9y/Q+dNfM
 jt+W0XpqFAMoUXBYoJUuCuJtsec6FP3vDUcgIbq0bmNauHAbcR1tKcbjkfT3w7CJQYiAhRc1XW8
 OYfY/WYh2BuIXjwnwKLeNUGKWplH1JZmZRm+V6SOlW1spg7ba4hbSg0xt2oEJjNdD5ph5g+pOAc
 2IPLTAjPYthWIAL7KpVkO6BTqG5mAZrNs3s00XGK0s60hVvSstgSMllQSB3wMxxyxOniabXkj0k
 GN57KcGOi95VbJ84mmURg=
X-Received: by 2002:a05:620a:45a8:b0:953:2649:e49f with SMTP id
 af79cd13be357-9562b55492cmr877333485a.19.1798018725039; 
 Wed, 23 Dec 2026 01:38:45 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:953:2649:e49f with SMTP id
 af79cd13be357-9562b55492cmr877329985a.19.1798018724563; 
 Wed, 23 Dec 2026 01:38:44 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:43 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 06/12] target/riscv,
 trans_privileged.c.inc: save opcode in trans_sctrclr()
Date: Wed, 23 Dec 2026 06:38:17 -0300
Message-ID: <20261223093824.55556-7-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: dYIs-dVl9XKlRiSj3_JoNE-h7rIHxFtv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX4sEUS1tArhm8
 aAcmJn8q84Xzdm1vy6E23Djd5HObQhcdRTx/R6itS4fedccl6DguK8Dp2disJbEYO1E0ziQkP6u
 3jmOrPnwnQXZLUOySLD06K6e8RyaGos=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2b96a5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=wv_vVQYANucDUOjnhWYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: dYIs-dVl9XKlRiSj3_JoNE-h7rIHxFtv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX9J2JdFN3PG12
 MTbgNS8Mn2yBx/+WUlKCbTcIsV7WYi2K6UuuJacj07pglrF0gDRkq8qVfa2FdOdcSOGTPUYCXDJ
 q+PZ50CMXQpFpB0CgTa5hS6iPDvtIwNjowa8t8mXNdUUclzyiGG3RTOPPaF0q+jqMkCU951CWt7
 mOobarOCm53/rFqzxoyoVyC7NNRbBnxLJHgERG+DagO7f0A4vmogK5PsyJ7WWb9F591lmmT1PUP
 Bfo8einzzbi+gky9qlh0kFgZHmu/WEgcF9wMlpGGI5+wHhHIVy8WcB9rvePYBwZVZ2gR2YTf0rz
 MA9jFw8JzDYo8VpK8aoFsxyj93LWF3UF0n2Qdc3lcfoH46Xz2MZwXUU6mtVinn0cHVm6nsF4Wij
 phO+Qma6WSsZO1Xg7lIEMgHsIu0wLlBSg/QJ+F1lN1EtSm3jiQT7RrwJQWYSyP7+Ip9J9JVAoEu
 JfVJh82cnyAnM4hIfiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We're missing a decode_save_opc() call in trans_sctrclr() and any
exceptions that the insn might throw will have mtval/stval cleared.

The gitlab entry mentions a "SsstrictS_IllegalInstr-2040.S" test but,
as of this writing, there's no attachment in the link.  The regression
test was AI generated based on what was available in the bug
description.

AI-used-for: tests
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4200
Fixes: 9e69e760fdc3  ("target/riscv: Add CTR sctrclr instruction.")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 .../tcg/insn_trans/trans_privileged.c.inc     |   1 +
 tests/tcg/riscv64/system/meson.build          |   5 +
 tests/tcg/riscv64/test-sctrclr-stateen.S      | 100 ++++++++++++++++++
 3 files changed, 106 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-sctrclr-stateen.S

diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
index e22df6fbe7..de629c45fb 100644
--- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
@@ -85,6 +85,7 @@ static bool trans_sctrclr(DisasContext *ctx, arg_sctrclr *a)
 {
 #ifndef CONFIG_USER_ONLY
     if (ctx->cfg_ptr->ext_smctr || ctx->cfg_ptr->ext_ssctr) {
+        decode_save_opc(ctx, 0);
         gen_helper_ctr_clear(tcg_env);
         return true;
     }
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 5afdfd3990..df7346ef77 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -236,6 +236,11 @@ tests += {
     'cflags': cflags + ['-march=rv64gcvh'],
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-sctrclr-stateen.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-sctrclr-stateen.S b/tests/tcg/riscv64/test-sctrclr-stateen.S
new file mode 100644
index 0000000000..70ac2553b8
--- /dev/null
+++ b/tests/tcg/riscv64/test-sctrclr-stateen.S
@@ -0,0 +1,100 @@
+/*
+ * Test that sctrclr executed in S-mode with mstateen0.CTR = 0 raises an
+ * illegal instruction exception and writes the instruction encoding
+ * (0x10400073) to stval.
+ *
+ * The exit code is 0 on success, otherwise the number of the failing check.
+ *
+ * Reduced from the issue described in
+ * https://gitlab.com/qemu-project/qemu/-/work_items/4200.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATEEN0       0x30c
+#define STATEEN0_SE0    (1 << 63)
+
+	.option	norvc
+
+	.text
+	.global	_start
+_start:
+	/* Unexpected traps to M-mode fail the test. */
+	lla	t0, machine_trap
+	csrw	mtvec, t0
+
+	/* Delegate illegal-instruction exceptions to S-mode. */
+	li	t0, 1 << 2
+	csrs	medeleg, t0
+
+	lla	t0, supervisor_trap
+	csrw	stvec, t0
+
+	/* Give S-mode read, write and execute access to all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0xf
+	csrw	pmpcfg0, t0
+
+	/* mstateen0: SE0 set, CTR clear. */
+	li	t0, STATEEN0_SE0
+	csrw	MSTATEEN0, t0
+
+	/* Select S-mode for mret. */
+	li	t0, 3 << 11
+	csrc	mstatus, t0
+	li	t0, 1 << 11
+	csrs	mstatus, t0
+
+	lla	t0, supervisor_start
+	csrw	mepc, t0
+	mret
+
+supervisor_start:
+	/* sctrclr must trap because mstateen0.CTR is 0. */
+	li	a0, 1
+sctrclr_insn:
+	.word	0x10400073
+	j	_exit
+
+machine_trap:
+	li	a0, 2
+	j	_exit
+
+supervisor_trap:
+	li	a0, 3
+	csrr	t0, scause
+	li	t1, 2
+	bne	t0, t1, _exit
+
+	li	a0, 4
+	csrr	t0, sepc
+	lla	t1, sctrclr_insn
+	bne	t0, t1, _exit
+
+	li	a0, 5
+	csrr	t1, stval
+	li	t2, 0x10400073
+	bne	t1, t2, _exit
+
+	li	a0, 0
+
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+
+	/* Semihosting call sequence. */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.43.0


