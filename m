Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD8A606A334
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EHe1+tsk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgFes-0003SI-Sl; Wed, 23 Dec 2026 01:17:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFeo-0003Rl-Jw; Wed, 23 Dec 2026 01:17:02 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xgFel-0007Xx-TT; Wed, 23 Dec 2026 01:17:02 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN41V2j2393199; Wed, 23 Dec 2026 06:16:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=zHx98oi+tXcDghjSaZ8OEQSpTjyQTKnRfiQnthn60
 Ng=; b=EHe1+tsk8P8af6mYXGxnltU3r7XozWp+Gpj0Dfu+KVtZu8c5FZOyjSyWk
 5p2nsX3580vNEmKZUxPqZsCvezaVTABTlgaBv6ILWGhCBXk0mBZKKnofoqK8WB7x
 KTQgaEKHLLzZ2kMhUev04dy6jQqw+4ReSADtqTNVG7zzv8OXacGJdObpqphCZPH6
 NKiEHV29Qn8bhk2TNodoDhAPiOhNK+3z4fFdt9ltzoluonUQrk2IKjfUi73DoC2N
 NgLHSrlFqtwtjFJAiD9GKYXEvjbm0I6DQ/jtMdQOaw/xVsajqzIO0QL32T/7o9nL
 9P4TCsIsSLn4z1FEjQB6COxQ20Gig==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkgqh8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:16:55 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN44YSb3258603; Wed, 23 Dec 2026 06:16:54 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19jtmf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 06:16:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BN6Grpg41419280
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 06:16:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 16BC758059;
 Wed, 23 Dec 2026 06:16:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BBE2458057;
 Wed, 23 Dec 2026 06:16:47 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.52])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 06:16:47 +0000 (GMT)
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
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH 0/5] ppc/pseries: Add Power12 support for TCG pseries guests
Date: Wed, 23 Dec 2026 11:46:24 +0530
Message-ID: <20261223061629.35016-1-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: oYwk7yJVHgIbLR9ywbu7dmuCwi6qrnB0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfX8VyyeLELvu8q
 N1vTXHMFgtjarXQFD1Q0nW1FA+KEkMKR4VWNbOdDdCTQ5YQQ/f4PxnPq6+dIepTstfaDad8JWeH
 By4KNFrQydpFoORA49pyyKe5ixwv6Fw=
X-Proofpoint-ORIG-GUID: J9HDoEVMH04oe1qAwBKgBc4RS7vv0suJ
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b6757 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=ZHvvM40Q65qUL7crmPIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMSBTYWx0ZWRfXzAlizIChmnhh
 eNZus2LXAtb9/vqaMxMcF5pj7naDkC1ZlJo4NPz3ZeD9aWvjNN0s+wutf8XVn4EZ2ueC6n+Qd9G
 8ztYBm0zGe1N1tMiKhzHiHimtg5VKd0maMTk8bAy7CaGaub7g31W61WNHqfuAIfiUCe3QngAJU4
 A3U5/sSwIOA/oM67j4JgONbZuW7eRyPInvb2gd6xmuoilpaK+Gp32NhsuRxlrKO1oh5Mxfiamq/
 E25YwRQRgk7SMGPk+dUwDTuluauTEy3BBK/z92meMxHRv5AqEMMfwMAbNWy4My1Jplt0J3aMwOo
 BA0g9fWnNUgfnF1NmJvO+jz0NEz0UVXFHgM5WdVeXt922EU43ojwRzw4z74oEFNE88U+cDlf5tF
 LTlxyhMksAFSAvP8eK4Nsmx3cYUuB6u7LOgReE3wftdVoWxLoPMRJulzaf4Yv+svyzw9GMxQN+n
 jjqN86Q1GgitF3+7dRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230021
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

Patch 1 adds PCR_COMPAT_3_20, the logical PVR for ISA 3.2 and the
"power12" compat mode.
Patch 2 adds the Power12 exception model and handles it wherever the
Power11 one is handled.
Patch 3 adds the Power12 DD1.0 CPU model.
Patch 4 adds the Power12 sPAPR CPU core type.
Patch 5 lists Power12 in the pseries documentation.

Testing:
========
1. booted a Linux guest to a login prompt under TCG with

   '-machine pseries -cpu POWER12 -smp 2'

   The guest reports:

   "Power12 (architected) 0x830100 0xf000008", and lscpu/cpuinfo show
   the PVR as 1.0 (pvr 0083 0100).

2. Also booted the same guest with

   '-machine pseries,max-cpu-compat=power1{0,1} -cpu POWER12'

   which negotiate the Power11 and Power10 logical PVRs (0xf000007 and
   0xf000006) respectively. A '-cpu power10' boot is unchanged.

3. '-cpu help' lists power12_v1.0 and the power12 alias.

4. 'make check-qtest-ppc64' passes (34/34).

Amit Machhiwal (2):
  ppc/pseries: Add Power12 cpu type
  docs/system/ppc: Add Power12 to the pseries supported processors

Frederic Barrat (3):
  target/ppc: Add Power12 compat mode
  target/ppc: Add Power12 exception model
  target/ppc: Add Power12 DD1.0 model

 docs/system/ppc/pseries.rst  |  2 ++
 hw/ppc/spapr_cpu_core.c      |  1 +
 target/ppc/compat.c          | 29 +++++++++++------
 target/ppc/cpu-models.c      |  3 ++
 target/ppc/cpu-models.h      |  3 ++
 target/ppc/cpu.h             |  7 ++++-
 target/ppc/cpu_init.c        | 61 ++++++++++++++++++++++++++++++++++++
 target/ppc/cpu_init.h        | 10 ++++++
 target/ppc/excp_helper.c     |  3 ++
 target/ppc/tcg-excp_helper.c |  1 +
 10 files changed, 109 insertions(+), 11 deletions(-)


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
-- 
2.54.0 (Apple Git-157)


