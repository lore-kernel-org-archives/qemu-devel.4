Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23177606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qZN21Ndj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhwl-0002vF-AW; Fri, 01 Jan 2027 14:05:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhw2-0001nz-PD
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:05:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhw0-0006CT-CK
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:05:05 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J1CI83299522
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=BRL+j8WNWM4OSBLJp
 qsCuLhaxWlHaq2XIWsTRT97ImU=; b=qZN21Ndj195IM6kkfiqfueeaEZY/nrd8f
 +/8ueNq/pUaBhqzXahP8BAtALYZNPsL+jRub/GzPGJbGD5EcYBS0QqZ+7mVsF/dO
 04bhYjNbwSqHtU0bPRImu4rSeox7ixEaJXlN8SbfTm5WfIssvL5qKnpqBb1ZwDCP
 allb391bR8SfvKHpf3P4gwUNV0G4x5ZW5c1uHwgon773N5Z3p/tk5Z4q1sGbpOSK
 5c/0isHv6APEY1Uhys7dcwK0S+NGJ31ZAkF+5YtC3/Ev43vEIp5xruTHAjw8Jun+
 ExmOPXuqjRmZuiXhwaa2oJNyZTfNqvFwe3F5glCtvdOd6/TNXUsIQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edprv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:05:02 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InJwW649399
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:05:02 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabma66-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:05:02 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J50Uk18153988
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:05:00 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C5A9F58056;
 Fri,  1 Jan 2027 19:05:00 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 272345803F;
 Fri,  1 Jan 2027 19:04:57 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:04:56 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, Chinmay Rath <rathc@linux.ibm.com>,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PULL 18/18] docs/system/ppc: Add Power12 to the pseries supported
 processors
Date: Sat,  2 Jan 2027 00:33:40 +0530
Message-ID: <20270101190322.26493-38-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX4UwJJ6GB6GAk
 92jjugE5gG638vGYi309QCoOBYQc3nR0euBjKZwL4ax+vX5ypmPCuO2sQ5y2L/V7m46q69RRqaG
 /8P3eljzF4vjAjSO1Ka18jkRNu9584M=
X-Proofpoint-ORIG-GUID: w-0JeOQY5AU3JEQ1Fuo6NolWi9bvN9XI
X-Proofpoint-GUID: w-0JeOQY5AU3JEQ1Fuo6NolWi9bvN9XI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfXxpLpqMcu42Gf
 uxslVwiVBxZ1worjjV1UX1movrPk4l+08uBfTCLRCJzzl/P8uRcyux5mHvnBxlrLfjnz+/+pGbK
 p0Vvu5+j6aTT2NmIMuSs2GfMLCoPRmAKZ8kEgwNfsj91ircXfZtVamXNgwk8oTT1ZsEoVyPE7PR
 /XF8vloQnJgS+AGbENPLMpza30GgX4XWSEnDvMBaBYPZlpr4tIboNIWKL3LqLDPqcGotXt36DJS
 ZGh6/dBFvrN/D0ZBPBs1VFKCU1AYDwAcOspci4MqSHVsgRAAxoUyKvG264begJ7Ip11Dsa0ciVx
 U4X/Vi5nXKwDp++JlEtXpcM2iBS1C/a0PBeK/vdfjAt5n1lnc2gKLrk0otYOjPxZn+0FDN1FtKZ
 gO6tGayueJSyIgtfmAt1iY6kHPaD/KcMBK/OOv76iodrvH0vrM+QiJcTrE5b3fOmetOE0G05wDZ
 /fyWKjYvorwA6leuxPA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37f8de cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VnNF1IyMAAAA:8 a=9nHYanck9KbyfCSaITwA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Amit Machhiwal <amachhiw@linux.ibm.com>

List Power12 among the processors supported by the pseries machine, and
among the ones supporting XIVE.

Tested-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Reviewed-by: Utkarsh Verma <uverma@linux.ibm.com>
Message-ID: <20270101130144.32963-6-amachhiw@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 docs/system/ppc/pseries.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/docs/system/ppc/pseries.rst b/docs/system/ppc/pseries.rst
index 8bd8eae617..c73cd046b3 100644
--- a/docs/system/ppc/pseries.rst
+++ b/docs/system/ppc/pseries.rst
@@ -20,6 +20,7 @@ Supported devices
    - POWER9
    - Power10
    - Power11
+   - Power12
    - Support for POWER5+ also exists, works with correct kernel/userspace
  * Interrupt Controller
     - XICS (POWER8)
@@ -27,6 +28,7 @@ Supported devices
         - POWER9
         - Power10
         - Power11
+        - Power12
  * vPHB PCIe Host bridge.
  * vscsi and vnet devices, compatible with the same devices available on a
    PowerVM hypervisor with VIOS managing LPARs.
-- 
2.52.0


