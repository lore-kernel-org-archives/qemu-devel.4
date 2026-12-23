Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF23606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gFrXvRS3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ed37nEHz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIoG-0002eF-0G; Wed, 23 Dec 2026 04:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoE-0002dU-Tk
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoC-0001H5-GD
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:58 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pIID1020685
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=4QJ/3zPgFd3
 XlCZguuJAcm+0aCnLf5F5PT1klFxHQ/k=; b=gFrXvRS3ORB/qDTIMKTM3hIWPOz
 YnXSAnuKtaYRFhRuyVpnhHJJNE3YWbD4au5yRqilG6VAP6jjSbXtk5l4T0In1Kyg
 BeJYaEWtH47qUlG/FpYeTpvwp2oApJLdkBEJL85+O0pccAcEZJ/sACwX2gDBNU8Y
 QAkkzuVC3CTBI5+94T1yGLQDnf11sFHm6fVkqq81Re77/ynpsObg5/VWjssLOFjT
 GVOxXhm8jW0imfTRqyUYCPzAlibGZxat5pnVFyT58CZgoSxP0kjgQivC4n57S3vT
 uREv5s+A99Fu31Y4Y5kPyIoAsCQM1pMHw3GTbp94HiYk77aqvyZ4os65QJg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rqcq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9538d0fc59aso347080085a.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018735; x=1798623535; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4QJ/3zPgFd3XlCZguuJAcm+0aCnLf5F5PT1klFxHQ/k=;
 b=Ed37nEHz+XIVkIjOxvEpheqLidCY49+hpojfdqVny46mzp5N34nTpm9kaZmAWAKFNw
 edPlRIuxdT39e4UDWoNATgc6qIXqHUEKH3sCugzhGT8goleiedztsJrvHeNSz1825zLf
 nQFphfupWaCAszKgvuk3uqjG6blj+O2hWuiH81nqMJuk71biJTl2lRQzYTulIETEfIYS
 ttZ4qTsq4Qt0FbrjIZ1ucHcnPWQjUNhMpOywbAJZ+EvQINLtKQh34Z3JTSBQIPSDStyx
 NeSIxsJ6jsOX0yBprroi/U9W6bbPvXOgQEueBGeesvBNNwJyHBOAJzARI8Y/NITFp490
 8JZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018735; x=1798623535;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4QJ/3zPgFd3XlCZguuJAcm+0aCnLf5F5PT1klFxHQ/k=;
 b=GcbzC9Ld0jg6ahcV69DUmZZo9cl0fWdRBvBVrJBsoPJncQ8jMgi9riu1RJc9wdSxV/
 lH1lfuH8E1NCIIwfPIoqvIjEvKehjhxEhHfzwT6ROxD3S6Wclbskvjvk99x9MUybf6lC
 rHiLjztYvd49A3EJ2JXUPMtsAdaSgzaEtZb6bj2qtuGk4zfzQ+copMN8ZSTtCQeu/7Ov
 fXoe8du20PIa36PjhlysO2hK82/VS/suNJxMZbsjnEiETG56YFeUIIe8hIb0z/d2Vvgy
 7bgUdzxxgWlgUC2qQZjngGPsxbwvpby+JxRfmW0PLV+vx5QAIKp2ADioz92MJj8tq10Y
 md+Q==
X-Gm-Message-State: AB4q+uFZWTGVtWz0vfpz0neuv8J6yOGnFGdlQ5kX5uB6KLrBFr1Qc6sb
 FAHfsUKTjXRlveqwyoS095We3YVmPLY2vRuw2G/so5XBLyNWLDmxSAl8v7g22keqTjZB6uRz2T6
 mSNoQhV+bZ/6mz7atDzjc6nZMrWlL/oTDcJF5ghaer/QRNqM758YN1ZEv6zMNlZ0vpw==
X-Gm-Gg: AZFdTZdfzX8wh43x/KZz8skdepgjWxyfo4b4bEkXnhoPIE0m++Hot8vLVNwMKYYkSJU
 RGjF4WqPNL+FL/5LeEiZ4er6Qff7saqkP5jTNmZdYERGMyvRMf+04UfM+9Dp1DwAUSWSZ+8f0iE
 x8NAYYskuj+HHuTq3N/JktIOSLLGeNodvtuBStLxjspL4n0b91MkdNRvgubjUagfxvLmY7+tlCd
 BMNFDZ0YE5kDMXiYJK3OdinGpcEgEPrOMCcsZhtD3KsiCUdIf4T2dSXRbFFLQbzRu0fG2pLB4i5
 sbbVgLmZ8cTyqavfSRqFBGPRd6uG6K1CQAr2YYSZvCHeCvqY4XIW8GrsUS3mOOWLt5dcXw+3g0K
 Hws16c4yNUfDhx9oL0+BOZKCltVOAwM/4+859yEnawV8sATofe98DDwx4VY65vKZQu1ogF0jDgG
 U4G8Lr7HKGFbU/BeIX5QU=
X-Received: by 2002:a05:620a:2587:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-9562784234cmr845821485a.3.1798018734602; 
 Wed, 23 Dec 2026 01:38:54 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-9562784234cmr845819085a.3.1798018734189; 
 Wed, 23 Dec 2026 01:38:54 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:53 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 10/12] target/riscv: fix bit shuffling in rmw_vsip64()
Date: Wed, 23 Dec 2026 06:38:21 -0300
Message-ID: <20261223093824.55556-11-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: yKMPEqA3DWAkH-w-VFFJj6xyfQrHRvCb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX25bZSUJpz4zi
 TZmudp8WXkZJ1J/DhzVIqMpz43Zk0TxcBcqa3flYn2SriGqcYCHVF8zLzBc1MCGPjEfbGDYE7Yx
 MJx6iFLLq7/Uz2qBcZF+ff5x+yMCT8s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXwuWgUrEKQBCI
 +sXxSeWEKb6r8DBb+BZHt4fAV+fw4V/+vP8ssNlr0L6f9PJA0nKVGErpSed0Ytd5r5jecnwEGxh
 71MSCQeZ8jRT+QeVeX7eshOGcvmv1cCLKpzCM/Yn+oEJ8rQAYQvAKwvvLtyXnCTl1ofQ4dIh+33
 H6rQMxkiCpDLoM2ipnTXdduHJ2icYc583pgXyHc+LD7l6cL6iTnBX3joO01qlvc4GeESYLF/+vi
 CGHww2MQ6KgyNhIZidkjsmI8fMUKGs2/PzM7XpgKE6CU+5tJOzcC2YhCYs4HF8yLV6Kckslwojy
 2/0ETseQNCTT3p1Tr+tbdu/EhzrQLjd1PN2JiGt7oY3Ug7/CYhflJQ+C8wtG7wZumhs5Z5tlKnW
 ECe9HT8dmxyJhjTWBi3ozE+Ea4VzfidJC4lbSO3+zwPxyPq7X7Kzbh9cK4ExGfbf0qWvoGECDoD
 seqphasWSuZeSdmK/lQ==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b96af cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=UYWrfUHtn_bZGgKpvOMA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: yKMPEqA3DWAkH-w-VFFJj6xyfQrHRvCb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

Bits 2, 6 and 10 (a.k.a VS_MODE_INTERRUPTS) are not read/writable in
vsip.  Bits 1, 5 and 9 are, thus we do a dance with 'vsbits': a rshift,
clearing it and then doing an IOR with 'vsbits' lshifted.

This works, as long as we remember to to clear from 'new_val' and
'wr_mask' not only the writable values but also the non-writable.
Otherwise bits 2, 6 and 10 will end up spilling into hvip.

Fixes:  40336d5b1d4c ("target/riscv: Add HS-mode virtual interrupt and IRQ filtering support.")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4590
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index ba81199a9c..39014963f5 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4723,10 +4723,10 @@ static RISCVException rmw_vsip64(CPURISCVState *env, int csrno,
 
     /* Bring VS-level bits to correct position */
     vsbits = new_val & (VS_MODE_INTERRUPTS >> 1);
-    new_val &= ~(VS_MODE_INTERRUPTS >> 1);
+    new_val &= ~(VS_MODE_INTERRUPTS | VS_MODE_INTERRUPTS >> 1);
     new_val |= vsbits << 1;
     vsbits = wr_mask & (VS_MODE_INTERRUPTS >> 1);
-    wr_mask &= ~(VS_MODE_INTERRUPTS >> 1);
+    wr_mask &= ~(VS_MODE_INTERRUPTS | VS_MODE_INTERRUPTS >> 1);
     wr_mask |= vsbits << 1;
 
     ret = rmw_hvip64(env, csrno, &rval, new_val,
-- 
2.43.0


