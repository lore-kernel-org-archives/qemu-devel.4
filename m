Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB72606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XzTDS2xG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kvm2nKqM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIo8-0002aw-E6; Wed, 23 Dec 2026 04:38:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo7-0002aN-Ct
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIo5-0001FU-Oi
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:51 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7p6812100253
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=gLCg6JBshOj
 +VAab1ty4dy9AenUIoMwEIdCKbs/Lt+Q=; b=XzTDS2xG2M1PFxwNNOmUSnyTh2y
 FCUNH7XxEO44oD+i7VzSEq4jNWQmIu8kdOykcLPdrXjBc4H6Fr88WwdT6Wyu5ROc
 eiDYoVZqU0fXaA7D1FfeCAFlQxJMnGW1Yv31zdFRYRDQcpZgTZAsp4qxmzPXo/5r
 xyyGycn45nqjnOQoiLtCySUDyPJzrZ2Kaay9o46Ehfw89yesgXELQZvVQDlowSTe
 e6BrIGA3+TRph04wqQxJ1hhwfxmLdNo4/4v0jhoKe0vARQItVHZ3wh57AWZOo+JO
 W2Xn+7UXMSoJZVixLPmZXXqfw+EetK8romMGuim7E0yvvjf1eOuCcxJfnHw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacb1un-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9525571f5ccso398705785a.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018727; x=1798623527; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gLCg6JBshOj+VAab1ty4dy9AenUIoMwEIdCKbs/Lt+Q=;
 b=kvm2nKqM6282WbSTeuxsSdmnTGKV7NFfAvwtqGdMTQIpVkWsF3dwLsVuUFm+Zf/7g0
 20PYUjDahcgYZ6pJUsWn8CqjKL4tbEr8bPd1urY/YZtbA7zKrVlUBkjmJF8rNhQk6L2D
 ZRf7AdfuE7D13WtZgWdRbssG/OuEZN/McWYyzFmlomD+dBwwth+oMMEvul2+ZkYKIYWq
 WsKeYk6M6mvmmWxzRwd59fSXBYyzwO90h2feTz6KjVO2P54+wIVSJHNjIxi7ECVdlzMs
 isF7J182wD69UHjwZP4sxa5EZ5VcsPZanMmpgzEHZB7rBPWZaXEra+AuW7palYvIZcd6
 LyCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018727; x=1798623527;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gLCg6JBshOj+VAab1ty4dy9AenUIoMwEIdCKbs/Lt+Q=;
 b=R0JDwgJSyxwqSuHfHTvNwIKFDoK6DawszzfeWIsD7+4CCy9TRd9oM/DxidvuoeAews
 DrbaDNsSLyQJqaZtRS27/sFE8v787njsgbc1T6HKwvE7QGaGCgtsF9kQ+SRBDZxZf+lt
 umsKj/2UNt0AtozuKbJPlYFj3q7en/i842K+LzmBiiXMZY/JjCMWDIS2Dh42PL6D/sSM
 ez62V/7dJdk80FB3llOaEMwkhGd6tfKwpXWkvLyyngGA1mqT99z5OUDiT7NJ0F9TiPJ7
 rqFlRD7yZSSpMfPevkLpx3v9D/jRTwOqKmDN+6jMamXFKPyrQNSPj6G9AO4dnAVzAKLA
 SVtA==
X-Gm-Message-State: AB4q+uFLpxSMawlmd69L8J4nAyF2nPkjRD+8Ll5IOIB6TJplq8rFsz/m
 7rjq2o0uVNgLxW/KkhZ/On4hT24JDm7GZmolnMtQM09p8Kq6nTuydMPHsMxawZLYnfQz30cFeaz
 Ij27Dk4AzK38f3kVbEC0gKa3Uoq/BqVP7MVuaEl/NkM7ioms9+PDJllSCOwSyMCziFg==
X-Gm-Gg: AZFdTZf3nt34uqv9in7RvDrISmYBcrD/rcH4l8kJH5nT/wGuwtcMBmiCkjgMM5sNEtv
 ZADqSA3+PCMPeY3DH7TCI9Jw7uvIUiHSzXTaI7Qbcnnibt21XnMOiiFvXCtlJhJUz0TgEXDPHfs
 8awl6Q0yas2Ygy9gBTYQlZd6O05fgoL0uzubhbspwK5r+2iuNbkpg+Nxd7WtBNs+Mr8LX7u28YD
 Dz1mDYkJ67toKRCThRwwbv8V0ph62Mdp8US6SKLzTL00YRCsR1e6ZOrTuviX8PEx2LykQYg5+/U
 CtlqghoL4zqGWkAOOKLPw4Av8pT355aVro77qXV/y2IbkKfErufy4h01a43ZQhlvDdJZ9yZg49R
 CUtg0Azvd1uLASmnIBmwudy6BnOYJwrDHPYmkQbG4IcVDq4yM6Pv1JMNQ4Umz4Bm39doqQHTIgp
 zlwJtpvTUyp7GNCzhH0O4=
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id
 af79cd13be357-9562c003ffcmr856545185a.77.1798018727230; 
 Wed, 23 Dec 2026 01:38:47 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id
 af79cd13be357-9562c003ffcmr856542285a.77.1798018726800; 
 Wed, 23 Dec 2026 01:38:46 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:46 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 07/12] target/riscv: remove mstateen0.P1P13 from rv64 write
 mask
Date: Wed, 23 Dec 2026 06:38:18 -0300
Message-ID: <20261223093824.55556-8-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 9T2mY5o7GUhNZLQMEsyy8nOQRFXluPZJ
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b96a8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=6K7xJKWNKd2ZCgWhSCIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX2bOJI1r0hbdB
 TCQ1E0MRsaPQ1rkVTIoHVWtktYE0WhEANRGwsoq1Bs/QSONlWXC/e+Xzm8N1beXXvGe+rb7Agfp
 HlXapKKWwO+wXk0tlEg6n0AociM6t7ZZm4jFL8ZSm5U+DY2JPplcHLzfQ8OeKINC1E9B3Aa36wx
 EMhwhXLwT95nWYBaNklkgu3qIscSUWCJZwoXs//SbGcbqjVUj0WYwh0NB/G7dhV32J/Yrkr4BOX
 95rXQb9ur6bBOrIOIu263tvFJZJffqumVq/fKQOssusgZ3+bxWRZkZDIsYB9yNd+/pbNSutv0Il
 oRlWqscm4frONxfQ57KrEmAVWdqPvtt3P23BFrggGGzw+XO/7f+WEWdbceVvmLpmQH73nQja6KP
 mGAMPNKFTboAi5vH9scHwfXuL31k+1qW2gVShTZerLEHf2BBcZNgxV6Cl/KaYI/mSZQMMtN5Oc1
 hcmnZa/FHucdzB9A/uQ==
X-Proofpoint-ORIG-GUID: 9T2mY5o7GUhNZLQMEsyy8nOQRFXluPZJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX1xQG0YaPo+3/
 6h6J2RWTV6r9Z2xnxh+brZNIT3qQcDaMdaRh4wQY2VBlROk2Oxbwt+rXSJOBdHQquoBW4EhiZIs
 Pb1CV5A/lABznS2ne5VOuQ1vn08SWIk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Priv spec says:

"The P1P13 bit in mstateen0 controls access to the hedelegh introduced
by Privileged Specification Version 1.13."

And

"When XLEN=32, hedelegh is a 32-bit read/write register that aliases
bits 63:32 of hedeleg. Register hedelegh does not exist when XLEN=64."

I.e. bit mstateen0.P1P13 is read only zero for rv64.  And, for rv32, it
it writable if priv_spec_1.13 and on RVH being present (without RVH we
don't have hedelegh).

Fixes: 7750e1065635 ("target/riscv: Add 'P1P13' bit in SMSTATEEN0")
Fixes: bd97e076606a ("target/riscv: fix RV32 stateen CSR handling")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4495
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index e4f35a81fb..e1043bfa20 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3889,10 +3889,6 @@ static RISCVException write_mstateen0(CPURISCVState *env, int csrno,
     }
 
     if (riscv_cpu_mxl(env) == MXL_RV64) {
-        if (env->priv_ver >= PRIV_VERSION_1_13_0) {
-            wr_mask |= SMSTATEEN0_P1P13;
-        }
-
         if (riscv_cpu_cfg(env)->ext_smaia ||
             riscv_cpu_cfg(env)->ext_smcsrind) {
             wr_mask |= SMSTATEEN0_SVSLCT;
@@ -3948,7 +3944,7 @@ static RISCVException write_mstateen0h(CPURISCVState *env, int csrno,
 {
     uint64_t wr_mask = SMSTATEEN_STATEEN | SMSTATEEN0_HSENVCFG;
 
-    if (env->priv_ver >= PRIV_VERSION_1_13_0) {
+    if (riscv_has_ext(env, RVH) && env->priv_ver >= PRIV_VERSION_1_13_0) {
         wr_mask |= SMSTATEEN0_P1P13;
     }
 
-- 
2.43.0


