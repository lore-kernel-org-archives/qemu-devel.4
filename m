Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A99E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jmyMgHuH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JV+FeXLB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgInt-0002O1-1J; Wed, 23 Dec 2026 04:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInr-0002NL-O0
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:35 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInp-0001CJ-Vq
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:35 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pKur3637584
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Ly4ZQLzTDqK
 ewao04YBoYYyvsS0zLR/TUKK1+DcvQ60=; b=jmyMgHuHgOYNiLY+F5eohWohfgd
 MRkRv8L36aR4V5FdswZdRcMY5x0sQILGFeFGMP3JFhV4Pw5Kcv4UQZkPElzCuBKZ
 NfGxL6koHe5eqemUmHO5hgKMfnbcL7HqtzTfzfQxgDV23I+8TahWutPLWQYsHjZ/
 Z4MHVYwIp/srWWYCQCjVfiNf9eYkfKm+Ihoc/yD0eDZH4S8fDMHIjGZCoa2l/tix
 UwamO/7u/1Bpj3lkSKPUD+ZD+MOxq0j3/CPmz7Qt9+NqzU1AQUoL5IheiPw8DBxG
 54de70Fp3Y/G15Xk+5LxD+TzKntRTCUbpqy00nI5jhIJs60iSe9UqtO0XNQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1s2n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f32050e72so81137685a.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018712; x=1798623512; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ly4ZQLzTDqKewao04YBoYYyvsS0zLR/TUKK1+DcvQ60=;
 b=JV+FeXLB+CUf31Qda9o0DxL6I55ngV+1noyLaNdJXIPN9iIJaaoWSxW3lsXUc5felt
 KSsiP5CZL9C8R0pC0UfXP0oc6x7nkIH7y38NBasF0n9XFOnw0Hg1nvGQz3PFnGKWHjwy
 85xgEvaqOIP5P5riGyGEnF/bd1qeKqQfCxJ7oitZwgD+vQOtOndEJDm4St1eqLL+BKus
 X+RJI6TI0olmW1mUUfRT7sEfZ5UVh4SVSqp/OdLVtn2Vr1qdIJAKVf5aah389pfuCLRk
 HrSk06DsAu/3dFzxwrz1A0OOybVqSfYrJ52Kr9hFSo967Qz8dXd48bPz572O95KcC0u7
 +Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018712; x=1798623512;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ly4ZQLzTDqKewao04YBoYYyvsS0zLR/TUKK1+DcvQ60=;
 b=s1FffYdNweIidm1sRY0GpVlShVhIgoiSLBYkDLQ0KsaSc2GZ2x30vz3G0ka7D9TSRv
 3JHY80DqGcAthQz0ZkTxTTB8umYAmmc96dC+f5eLGcL8OYaC/AhFI+APhAlPkvqAHLsD
 H1axVlwh/E5g+Zw3rADinUcya4Q5jMxCSIVdKK7XDInsUfO8NaQIAYGBIN1qVmGe4Yhb
 5ijm7MPrIXqR+xNQjlyv/hYo8nih6nbuCHFV0O6paqKyxo5w8h0b4nCbi8egedd9iYyt
 Xn2UFxrNI7kyH/tzE38BYaz+UvqE7pggtXOw3slBsHa7ynC5GHfjZCf32nk8+IyimqpM
 F+Iw==
X-Gm-Message-State: AB4q+uG03mErBS8g+qXA/6czqridNYYBvB9pdyn45j2u96s7yqVoqi3h
 PWRp8pxwr4XZbZfDXIZ2rYbJkBHa+J0Z+dpLaG+8BlMC5stoSF/gygzCUXJqz1BO+bu8x09GCgC
 7MgjNZ+I8x7ZNtLrw1rVzabRVoAkL1OvnnZ9RhroqSxVE4FW5XrOV3bytbXI/y7RXUw==
X-Gm-Gg: AZFdTZc6/CUHCrVzqbPWLtMl2hvzwYBIqaKikQp/2/tawBpKlX9fM1VtAxnycbUKQFI
 U7BXl9Nw2BwOI7qEeFpIyZoYRtLVn7NIExghVFIiEthM6aF8rUftYM9UUnIsjuz+rhzv/p1EeR+
 Kru9dWAbjqJJpoa6x8oJeCFce8VL+GLf0dxkdrNCZKZqEt8zvRImP2g908Zfy7AuG74rxDlOCAi
 wXWYrceAWadqEUgMUUKAiyMHAtWiTR/HpM9XHlF3FPhbJeDVBUuePFTZg+53JegiYLA23nIJr1U
 4mI9pqUJpVS2/EszpEDRDhfwMPY/RO4Jdn/WGGfy4huK3FqFSlonGfgiARfnBV+uqThG7+Dc+tY
 JX3WvhVsS+VByIIejQvASYge9zL3umOirph2lCD4cPeBLJdPJ1KAiXc4PNxdWmzC2UhiBFObYj5
 MKcq57eomFGlYsZcIgjKI=
X-Received: by 2002:a05:620a:3915:b0:949:6d95:f63d with SMTP id
 af79cd13be357-9562b5548a3mr870911285a.25.1798018711911; 
 Wed, 23 Dec 2026 01:38:31 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:949:6d95:f63d with SMTP id
 af79cd13be357-9562b5548a3mr870908185a.25.1798018711437; 
 Wed, 23 Dec 2026 01:38:31 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:30 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH 01/12] target/riscv: fix mcyclecfg/minstretcfg read masks
Date: Wed, 23 Dec 2026 06:38:12 -0300
Message-ID: <20261223093824.55556-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
References: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b9698 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=46kp7vDmQXCs8OqrIn4A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: ieDh-6PVBohgRIt9_dZA5qRA3EyG1qwm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXxPn4nFKYF7nG
 58hhD5Lpjx3ByzGJInnwRCEs5uyE6KvHdCRifh+SN/PQTNMFeTqV+lWnboF7TBMc+68VXYtTrdM
 E1VN2D3fbXAl0afi/2quLiyyXGc6egI=
X-Proofpoint-ORIG-GUID: ieDh-6PVBohgRIt9_dZA5qRA3EyG1qwm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX0Qa17pIjKWdI
 quIP633FeKQgzwBKbC85AIXb9rXDh5SYMTTga4dqx0mDRncWp29q5+rUgUI0al6z9s/Ubkfmclp
 C08HGK7LEym2Rd3xi5HYqVVCp5qRG54iO9gF0b526Ja6bQH75/5M3U+Wewtd9V2iF4LbKVQa8D4
 ABnQ9IY/5Ef4kfhn1axPFQ0BE74xlaLXxRdSmAOuY+k1nb91rlE0IVQviJfUj2YV7RAUHRyB7Ol
 WJ1EYjol9/JcfgTH3IFmO8oX084RlAw9kc+msoBEBChaHcJoCjyHXC7+9VSUdqNE6YIFaXGMyuv
 cVuEUtbeCkMJlxe9VhSWDlWTaweGNdAzXH56CU+kGxQ3C5zW2rmWGjkkKJL9VlT9OF6eEZk+lW6
 p2L9fbP3nBJGkrwpXz/9WD1fi+WImsx+hF+z81E0tszLhWhbk0ObOTxj4rVR6cTCEdmUXKFo7wC
 FgAjaWJ+wMIn/zg6/Eg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

We have a typo in the read path of rmw_cd_ctr_cfg() and we're not
filtering ~MHPMEVENT_BIT_MINH from mcyclecfg/minstretcfg.

In the rv32 callback, rmw_cd_ctr_cfgh(), we're not using the read mask
to filter out bit 30 (MINH) for mycyclecfgh/minstretcfgh.

Fixes: 6247dc2ef70b ("target/riscv: Add counter delegation/configuration support")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4832
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 target/riscv/tcg/csr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 734b384209..9cf0caea73 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1597,7 +1597,7 @@ static int rmw_cd_ctr_cfg(CPURISCVState *env, int cfg_index, target_ulong *val,
             wr_mask &= ~MCYCLECFG_BIT_MINH;
             env->mcyclecfg = (new_val & wr_mask) | (env->mcyclecfg & ~wr_mask);
         } else {
-            *val = env->mcyclecfg &= ~MHPMEVENT_BIT_MINH;
+            *val = env->mcyclecfg & ~MHPMEVENT_BIT_MINH;
         }
         break;
     case 2:             /* INSTRETCFG */
@@ -1606,7 +1606,7 @@ static int rmw_cd_ctr_cfg(CPURISCVState *env, int cfg_index, target_ulong *val,
             env->minstretcfg = (new_val & wr_mask) |
                                (env->minstretcfg & ~wr_mask);
         } else {
-            *val = env->minstretcfg &= ~MHPMEVENT_BIT_MINH;
+            *val = env->minstretcfg & ~MHPMEVENT_BIT_MINH;
         }
         break;
     default:
@@ -1632,7 +1632,7 @@ static int rmw_cd_ctr_cfgh(CPURISCVState *env, int cfg_index, target_ulong *val,
             cfgh = (new_val & wr_mask) | (cfgh & ~wr_mask);
             env->mcyclecfg = deposit64(env->mcyclecfg, 32, 32, cfgh);
         } else {
-            *val = cfgh;
+            *val = cfgh & ~MCYCLECFGH_BIT_MINH;
         }
         break;
     case 2:          /* INSTRETCFGH */
@@ -1642,7 +1642,7 @@ static int rmw_cd_ctr_cfgh(CPURISCVState *env, int cfg_index, target_ulong *val,
             cfgh = (new_val & wr_mask) | (cfgh & ~wr_mask);
             env->minstretcfg = deposit64(env->minstretcfg, 32, 32, cfgh);
         } else {
-            *val = cfgh;
+            *val = cfgh & ~MINSTRETCFGH_BIT_MINH;
         }
         break;
     default:
-- 
2.43.0


