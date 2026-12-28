Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AA5606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ge7DK6H9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5Au-0008F5-ID; Mon, 28 Dec 2026 02:29:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi59w-0008AO-SB; Mon, 28 Dec 2026 02:29:15 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xi59u-0008T9-Sc; Mon, 28 Dec 2026 02:28:44 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS40Ma72781265; Mon, 28 Dec 2026 07:28:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=9eSAt3r8XFZgo8o5k0Y0dK0Xnka20K2PQ1U8q5mco
 oY=; b=ge7DK6H9o3PKmIKxDFZdSoM7LoipmbYZI+QVPlQjD1BjPcaB6PoGEX3rr
 2YbmBw7vV1tGWiD7qlKm5Y4IL52AWSVFe13vUcLvpipqcd1jfzNEXhpwSkPSCPw7
 O5196ifYWEn2In2KHecPaOpyIIjeM8BsyFpbYCiMo2XTL1s4dT0huoZJ3jclrtYo
 4sc6hA7YRRTbTwYgJYWmoFQBSGzuHM02Iwv8pwWcGlrp2XxQEWNF58VRGuUoL6lN
 cm5ys/Y7Kz0k0lx2PhOBYjoKpul+Nm1OhMMXTrZdmz++9d9MshnoU6u3X/C3idSq
 ybUhPVvO8CbwXff3u8W8x8karWHQA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dwtbw-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:23 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3nMcX148010; Mon, 28 Dec 2026 07:28:22 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w3shg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 07:28:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS7RPLE197190
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 07:27:26 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1CC5858059;
 Mon, 28 Dec 2026 07:28:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D5E8A58057;
 Mon, 28 Dec 2026 07:28:15 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.214.75])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 07:28:15 +0000 (GMT)
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v2 0/5] ppc/pseries: Add Power12 support for TCG pseries guests
Date: Mon, 28 Dec 2026 12:57:58 +0530
Message-ID: <20261228072803.5171-1-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX3cPIkB8N+84K
 Pd9480p3s4PUEUDjirgqnLNwmiruyTgvhHfiAiojxUc7SNAl1cZZfiS67YBjV4VmZ0hATCMs5e4
 B+imbvx12G0H6ihE+i34xtQdL5XOMlU=
X-Proofpoint-ORIG-GUID: kyU48LceXZ7LD3xBl4q8QPSDJW-CKEUT
X-Proofpoint-GUID: EuLDIL8ZbrUlyWvItaqgCvV7rHJpDbBI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNiBTYWx0ZWRfX/LjPStw9LiUm
 kbnMCqNBbfkcrDkaJy9QXXWl+yl9xbtU5EiyAJMaKk91nrjIumsDPt+J7CYYizd6Lecl/vFHW97
 M8ChASm8gVNS6g0tN7L8JYTb+uVE7+xC3CFj50i3VJsEW5Cj8p98JgX9OG2ci2ul+jKNBeanMyK
 FT/TA+2diPUwc5WqapzjhCv/muQuai3Do4Re2oTynQX5PlKyc5xpD0lJfWTzJzMjV0FUvS2DzWe
 1bbazU6KFFn1Z83S9Z5QWId6BKNQTF8cga9ckXdqNVWTXnKvM8IUQH3UrYwosFipHtiI9wfISUi
 gZcuMt3pJ55wJ8ZOsOca62+9um4bzTBuRuWQQJcGXOrTYPE2KQIGUA+YCUZP/7CDT/VunjSgk7z
 qSDse53EGbhz6coucyYyvI701QBBdsa0Gl9vFjqfORBIoUT/w9im/r2NaG6Nr4qVEtPydLP4KC/
 sEAEB+UqKz+r5PW5vGQ==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b320f97 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=fOnEYKGszSfnZTJMgNUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280026
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Power12 processor (ISA 3.2, PVR 0x83) so that a
pseries guest can be booted with '-cpu power12' under TCG.

Power12 is modelled the same way Power11 was: it reuses the Power10
initialisation, and differs from it only by the PVR, the logical PVR,
the ISA 3.2 PCR compat bit and the ISA 3.2 insns flag.

Patch 1 merges POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 into a
single POWERPC_EXCP_POWER1x exception model, which Power12 then shares.
Patch 2 adds PCR_COMPAT_3_20, the logical PVR for ISA 3.2 and the
"power12" compat mode.
Patch 3 adds the Power12 DD1.0 CPU model.
Patch 4 adds the Power12 sPAPR CPU core type.
Patch 5 lists Power12 in the pseries documentation.

Testing:
========
1. booted a Linux guest to a login prompt under TCG with

   '-machine pseries[,max-cpu-compat=<mode>] -cpu <cpu> -smp 2'

   for each of the following CPU and compat mode combinations (patch 1
   touches the Power10 and Power11 exception models, so they are
   covered as well):

   -cpu POWER12: native, max-cpu-compat=power11, max-cpu-compat=power10
   -cpu POWER11: native, max-cpu-compat=power10, max-cpu-compat=power9
   -cpu POWER10: native, max-cpu-compat=power9

   The guest reports the following (logical PVR):

   -cpu POWER12                             "Power12 (architected) 0x830100 0xf000008"
   -cpu POWER12 + max-cpu-compat=power11    "Power11 (architected) 0x830100 0xf000007"
   -cpu POWER12 + max-cpu-compat=power10    "POWER10 (architected) 0x830100 0xf000006"
   -cpu POWER11                             "Power11 (architected) 0x821200 0xf000007"
   -cpu POWER11 + max-cpu-compat=power10    "POWER10 (architected) 0x821200 0xf000006"
   -cpu POWER11 + max-cpu-compat=power9     "POWER9 (architected) 0x821200 0xf000005"
   -cpu POWER10                             "POWER10 (architected) 0x801200 0xf000006"
   -cpu POWER10 + max-cpu-compat=power9     "POWER9 (architected) 0x801200 0xf000005"

   For -cpu POWER12, lscpu/cpuinfo show the PVR as 1.0 (pvr 0083 0100).

2. '-cpu help' lists power12_v1.0 and the power12 alias.

3. 'make check-qtest-ppc64' passes (34/34).

Changelog:
==========
v2:
  - Dropped "target/ppc: Add Power12 exception model" and, as suggested
    by BALATON Zoltan and Harsh, added a prep patch merging
    POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11 into
    POWERPC_EXCP_POWER1x.  Power12 uses it, so no new exception model
    constant is added.
  - The merge also covers POWER11 in ppc_cpu_dump_state(), where it was
    missing (BALATON Zoltan).
  - Rebased on current master.

v1: https://lore.kernel.org/qemu-devel/20261223061629.35016-1-amachhiw@linux.ibm.com/

Amit Machhiwal (3):
  target/ppc: Merge POWER10 and POWER11 exception models into POWER1x
  ppc/pseries: Add Power12 cpu type
  docs/system/ppc: Add Power12 to the pseries supported processors

Frederic Barrat (2):
  target/ppc: Add Power12 compat mode
  target/ppc: Add Power12 DD1.0 model

 docs/system/ppc/pseries.rst  |  2 ++
 hw/ppc/spapr_cpu_core.c      |  1 +
 target/ppc/compat.c          | 29 ++++++++++------
 target/ppc/cpu-models.c      |  3 ++
 target/ppc/cpu-models.h      |  3 ++
 target/ppc/cpu.h             | 11 +++---
 target/ppc/cpu_init.c        | 66 ++++++++++++++++++++++++++++++++++--
 target/ppc/cpu_init.h        | 10 ++++++
 target/ppc/excp_helper.c     |  9 ++---
 target/ppc/tcg-excp_helper.c |  3 +-
 10 files changed, 111 insertions(+), 26 deletions(-)


base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093
-- 
2.54.0 (Apple Git-157)


