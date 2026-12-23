Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26498606A337
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hrlL67XS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLw2muGd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgIoL-0002fk-GV; Wed, 23 Dec 2026 04:39:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoJ-0002fV-Us
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgIoI-0001Hr-8l
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:39:03 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pOs22805050
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=60Ed1r5u3Q2
 KDgJFoHJHvpKa3fecnLDSIqq1yH7g9Dg=; b=hrlL67XSJikUcvkLtCsIxfAFZGh
 WczlkiL3nmx9JZC4L2mHApyIIz5XTGKLvKm5/66Ul8jb8pFgP/5tozg33sV/MmB2
 CEt1x58CZKTl3fOiILGrwOR2QUXY5NxA4FpvYx2tT/fbMFA6BcutLDODuP/O4Ucb
 qdJMMY8y6ahEKbiKDyH+D5UZhN85usDXKvQEQKTmU6/QgQDmgScpoT4HqY/fbVCF
 /2oOoAxK9zxrz259i6lghRka1hDOZEFOKD7Q9ymv/2ZG6QrSja03bHjHnFDs827e
 /5kFGd5Sv5dekS/878K7sknOm/k/uZJZ14Hege4a/WNXRE60D0E0oEqmZag==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s8c9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:39:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-95306fbeb58so392081885a.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018740; x=1798623540; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=60Ed1r5u3Q2KDgJFoHJHvpKa3fecnLDSIqq1yH7g9Dg=;
 b=WLw2muGdnYQiOYYzAznuV7BtFJcunwbmJNA/lB99FRPpPc1LH3JP/RvxvHX/EnB7cT
 OtyZuNVcfMngHjCp6+8riKArTjBR2Eo2DLuBJhCOgBT7b/q8nr8ehVAYjIMFAXc3E7vJ
 g8HxpHTFDKiusAR48LTqMeUy60fCsbcKVgiY1+7Y6eQYsAGQv62FRHIdWmHWc5xIoUD+
 uzbvMgmQflylQs9HBObjgb5ldiKV6biNbdGiW0Ogo4PzmQE93VsvtbO19yOscJ+HKjIt
 FgFnJB7g3P/N2uKYPV8HUnq+LzH2ayijd6S3pH/nGtTcqpI9Z9Fr/qLhCIRkoLl3ZQkT
 Mx8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018740; x=1798623540;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=60Ed1r5u3Q2KDgJFoHJHvpKa3fecnLDSIqq1yH7g9Dg=;
 b=rSmXMo2igQnAEPBJrhnrEiwHCQjU5HzpXMrHdkpvjCyvsmHJm7tn+QquBHPjRh6D6U
 VEqwQirsH+vmRy6GeNJcCt9C7rKeVJG4adY+MD4RBOYDXtpE1rCXE0t/rRdsFSZjRcgJ
 mRSIIuUV+rfWQrXQOU3xPZBNughSagTF6uA9lS/VLHC+9nGptl3hUwUE9akbPPriJtSy
 irjTu8kaxyCk/aqHW6HHPvk+Fdrvhp7uc0fBLwpKHob59gZh8INru8ziHWcw65xnJij0
 vlRMacHXCqZrL2B20BdFGrpyX0YxwNVrkc+vk1cTd/eefNp5XEMVDv6Njw/0OWLfxdDy
 FEfg==
X-Gm-Message-State: AB4q+uFiVu3ILj81+U0F7tIjqMhoCIZDAmJ7/lWdiqtl/fXK6fChFd1Q
 hNozdJq2svcbQXl/+G0+cm2Ny22yj25YONKSCouqedGpKdGxrMnlHytjVaVnGsSQ4iBTpeQR3mO
 5tskd+2WrwhxbiAXcJVl1XfNudHyq2Agck/C+usdR4PO6qEnnXvakNr53mqiQqbqUnA==
X-Gm-Gg: AZFdTZdq9GCNxPQuWLwfRpQZU4gmWfKHT74YfheTvfr8DetcvLikFuUW2lZv+D0+1as
 ZBmD5GSydbJL1O7cWwKaKoaP9cUQKNUY5uEW/eA5wlNaktS7b20qyNsp83aWSEsTUVkNXdovnzC
 YpESGTRfdwmUz4jCCAoEfH6s62/7ldJzgMvAX7ZrOxz8gETzHg5J+Qy2KrL0Y7ViuFmwJ0fcuRn
 RQ74C7drqraj6sxVqOlWQUGrIr5+Llz3KkH5XolTA4DYKoP4DehGR/syAO4aOyjSIIspsL8bSij
 EDYD+X7VMrsImFmi7xhmqlf54KD23Kbtw6baNaGNbzPQ6eobEnM2P14gAVUBH1XxFCagHh25Z4B
 Ogvg7U9fp5aWWB1Y+UVtwgZ813fPs+nRL7hNiJzevXqAI7/Elpw5JWyJjgPVkLLrI9/IKSKr3lF
 2Qex2D+vYOW4XA9I9bVGw=
X-Received: by 2002:a05:620a:290d:b0:94c:9b36:73db with SMTP id
 af79cd13be357-9562a7bdda8mr903846385a.29.1798018739765; 
 Wed, 23 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a05:620a:290d:b0:94c:9b36:73db with SMTP id
 af79cd13be357-9562a7bdda8mr903844085a.29.1798018739354; 
 Wed, 23 Dec 2026 01:38:59 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:58 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 12/12] target/riscv/tcg/op_helper.c: fix wfi VU-mode +
 mstatus.TW exception
Date: Wed, 23 Dec 2026 06:38:23 -0300
Message-ID: <20261223093824.55556-13-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX1JdCvxbmQUnz
 sNzOjaW75TQJDprhL3WwFopbRl/f0mjovFqZcMPvmticChtueMtLvdgA1VuEc83Nqyvt2Kgi64Y
 DyFxB/6gOnJrXRxk3db9guKsm1+Yq0hi2kMFbOPpCJN7e20a5x47n/u2czbDnKfSksVPIi4+65F
 ZqmctV6WIW9ZSPwiITrNVu/YzL/4KsrMqu9K9eGaflg1WQ2nyvd23rdJ0MTFffMnhn3BlzO2YXu
 TjhchK/6j3X15YkjnrIjFLSDjp9SF0MoCkxVeOKePJ3o7P9c7sTa56GILX7gXyy7Q/mXyH9kVMO
 GrBsjpcDS8TpjU4Xx606K/9rgp+A6TM3b9QCWM4seIfpCg9Sxl6pyXhcjovaqZLQeDJfcDg8P7p
 jKDsMP+OQOSqQiDA9jVd2oiy2T8/E2iudY0ZEsxOulzJ6vAeW22/nMRS3lEY2x+2Ehf7Mnjjpba
 mfXb6moLOv1M9aNvFXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX6HFlul6n9gBt
 89jQmVl4Sk9zvzUF35gSkkPQyR51ULkiuHItt96JUxpTzYmZ/yDRhnJ2TB7T4rU4x0CDDhjBjwA
 KgmhLT2akVn2EDZV2ATEy8/SOX97HnY=
X-Proofpoint-GUID: cvpwDhB1zsbiPytNFcYXIEdwPdeDytTO
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b96b4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=1A4QO_dvqMaPahx-eVIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: cvpwDhB1zsbiPytNFcYXIEdwPdeDytTO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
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

This is a case where the spec requires an illegal insn, not a virtual
illegal insn exception.

Resolves: gitlab.com/qemu-project/qemu/-/work_items/4612
Fixes: 719f0f603c22 ("target/riscv: fix wfi exception behavior")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/op_helper.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index e9c0207e46..b7bf025713 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -647,9 +647,15 @@ void HELPER(wfi)(CPURISCVState *env)
     bool rvs = riscv_has_ext(env, RVS);
     bool prv_u = env->priv == PRV_U;
     bool prv_s = env->priv == PRV_S;
+    bool mstatus_tw = get_field(env->mstatus, MSTATUS_TW);
 
-    if (((prv_s || (!rvs && prv_u)) && get_field(env->mstatus, MSTATUS_TW)) ||
-        (rvs && prv_u && !env->virt_enabled)) {
+    if (((prv_s || (!rvs && prv_u)) && mstatus_tw)
+        || (rvs && prv_u && !env->virt_enabled)
+        /*
+         * VU-mode with mstatus_tw set throws illegal_insn
+         * instead of virtual_illegal_insn.
+         */
+        || (env->virt_enabled && prv_u && mstatus_tw)) {
         riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, GETPC());
     } else if (env->virt_enabled &&
                (prv_u || (prv_s && get_field(env->hstatus, HSTATUS_VTW)))) {
-- 
2.43.0


