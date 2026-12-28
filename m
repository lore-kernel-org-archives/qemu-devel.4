Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058A8606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n8tt01VZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi6N1-0002ce-66; Mon, 28 Dec 2026 03:46:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6Mv-0002bZ-2O; Mon, 28 Dec 2026 03:46:14 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xi6Mt-0003QX-5h; Mon, 28 Dec 2026 03:46:12 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS80s6h2928828; Mon, 28 Dec 2026 08:46:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=0KSsnYIm5WnS1YMly8t60Ek28Dc7zQZDs9rrj0vdL
 Tg=; b=n8tt01VZzwqM8dcSoN4rEjPQsUzsBdxQR1xXIoJkihPbbJokuKa1b36j8
 c0sRxY9bSpWR45lDB+nwwJMSEo1atSJikVZFfmi+ld4VxJvTIq5+Nn8Q+q/RLnnu
 Dp3tUMEZoD1fZbCAx7dXvoi+UDu46/krcZfVJbX+YeEAONec3fKlpFPUTCiy4az9
 cm+VQy9HMOaIl4k8Zfv6AsQCIh61AnFquHlSlKCAmrX6Spjq8ZBxfqSF4I1LrF+E
 ANetehDClyoQuO4CiGeuMWo9PZyJdoSUeIJDzO6iA26tEjxQJF8kzikefM/6X1WP
 qwnBxmcMs+dwQKXQ0j/XKrUvB5DeA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwyn7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:05 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7o6tZ2230562; Mon, 28 Dec 2026 08:46:05 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgkt4r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 28 Dec 2026 08:46:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BS8k35w25559806
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 28 Dec 2026 08:46:03 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C24A258054;
 Mon, 28 Dec 2026 08:46:03 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 338AA5805C;
 Mon, 28 Dec 2026 08:46:00 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 28 Dec 2026 08:45:59 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v3 0/3] spapr: nested: Fix OOB read and return codes in
 H_GUEST_{GET, SET}_STATE
Date: Mon, 28 Dec 2026 14:15:45 +0530
Message-ID: <20261228084548.191523-1-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX2VueRQOINmHx
 7fGxhtEMhvINCMawOAxZsV+STVyikt6tK4AtatGxWG3Iiy4y6uaEdNIayX6PCCqb++nn1oyZGij
 83U3S47g/XVq0DIdSCXfVrY9OPZ+VE2T0YRutUaIqVTggKL/Df8otcP+80g5FKPC0CaPe0fFGXv
 dP3XrWmkSSQPEhd0eUugorjz36Ysav1aUWGAL+PZTcr82uEUQRhLjzC67NTRj8D8Tk4CPs8OHNe
 cbSWcQ0eiozL5rkGLeF8HVbPOUg16jlEqp44Kln/3BVh+XiYkhburrzeYW4AY52/1HfOeqkkUSZ
 UWbMGRxKXaQDx6Jxt1/C4D1LPmWDYsCQEMNMQXB7tmEwWDuLl1RWGKo3mabkecbL4FGbTEE0kKe
 3Yn6fq4gr0kpWuUgfok90jCuHJDs9hvEROyVNIG1ObzTUhSh6iVRekypUp5o644P9TbAV8FMQqf
 HfcVy37V9zlzVmMRw2w==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b3221ce cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=p0WdMEafAAAA:8
 a=QVNxV7qvNjMemyBpoDAA:9
X-Proofpoint-GUID: AmCNMPqXWCzQcTwcSQOB_AkfdO1OZhSV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX/XqY33kQblLo
 lDvrCbb/XmyH1g3j7eAh1u3RQMJvcTUWymAUnBneNm29fxHkyYS2ZDB/owk5kOOQlSocZVfYWrR
 QWmHH5nJsNgCQnZbz2j6EyQlf6MBdDA=
X-Proofpoint-ORIG-GUID: wbbfwwr1g5uDWqAxFPtnRNB3bvrhSAkr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032
Received-SPF: pass client-ip=148.163.156.1; envelope-from=uverma@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes an out-of-bounds read of the guest state buffer in
H_GUEST_{GET,SET}_STATE (and H_GUEST_RUN_VCPU, which shares the code),
and makes these hcalls return the error codes PAPR specifies instead of
asserting or returning H_P3 for everything.

Patch 1 adds length checks before the element header and payload are
read, and fixes the over-read in log_element().
Patch 2 makes guest_state_request_check() report why it failed, and
returns PAPR-compliant codes per hcall.
Patch 3 (from Amit) rejects buflen == 0, which crashed QEMU with a
SIGSEGV in address_space_unmap().

Change in v3:
- Bring the assert(buflen <= GSB_MAX_BUF_SIZE) change from patch 2 to
  patch 1.
- In the patch 1 commit message, mention the guest triggerable assert
  replacement change.
- In patch 2 commit message, add the fixes tag.
- In patch 2, add the gsr_buf_too_small helper function.
- In patch 3, add my SoB to Amit's patch, which I missed in v2.

Changes in v2:
- Split the original patch into three.
- Return codes now depend on the hcall, as PAPR specifies.
- Added Amit's zero-length fix.

v1: https://lore.kernel.org/qemu-devel/20261120080829.195131-1-uverma@linux.ibm.com/
v2: https://lore.kernel.org/qemu-devel/20261130104850.190510-1-uverma@linux.ibm.com/
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4741

Amit Machhiwal (1):
  spapr: nested: Reject zero length buffer in H_GUEST_{GET,SET}_STATE

Utkarsh Verma (2):
  spapr: nested: Check guest state buffer len in H_GUEST_{GET,SET}_STATE
  spapr: nested: Fix the return codes for H_GUEST_{GET,SET}_STATE and
    H_GUEST_RUN_VCPU

 hw/ppc/spapr_nested.c         | 63 +++++++++++++++++++++++++----------
 include/hw/ppc/spapr.h        |  4 +++
 include/hw/ppc/spapr_nested.h |  1 +
 3 files changed, 50 insertions(+), 18 deletions(-)

-- 
2.55.0


