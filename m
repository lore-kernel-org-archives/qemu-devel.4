Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3DF606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KiM2f6M8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhup-0000d2-2y; Fri, 01 Jan 2027 14:03:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhul-0000cc-M7
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:48 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhuj-0003JO-OM
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 14:03:47 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0GYK536931
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:03:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pp1; bh=E2sxleXjUQr1boUSn7vTwgeXBxnp
 mrIOggfXzJ/NXic=; b=KiM2f6M82THd02qAlSOcRe9s7F0w+PUH3i1gJgl1Be4q
 qc2brejddDH2LqjodBjV7/j1umx3tud6+wr+UNXYPmYdiQemmguscmoU6kzft4HT
 HZSgDlMuUlHs78+6KG3EPqfY3Z3LgEDe16m/ZIsGd31puxl97gCYV6o4ZezmNMnB
 39uecsIYYUQwPB2yL9acFOOpMLhBLaIeStIFvdrjD13pBsoJZ/lb1XifQh/b3DMC
 67qFe06G8OoEzHyMOIv0iCSz8v7U0B4Y+Hg2F1lVB5VYptkUIOgfbzVAEp/0Crmw
 PdMXs1P8aP0NiKhFzqR3Br7+FsEyJESpP77+QnZgxg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt53461fq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:03:43 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InUKb2625862
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:03:42 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpqut20p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 19:03:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J3g3v18154222
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <qemu-devel@nongnu.org>; Fri, 1 Jan 2027 19:03:42 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 374A558056
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 19:03:42 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D77395803F
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 19:03:40 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 19:03:40 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 00/18] PPC PR for 2027-01-02
Date: Sat,  2 Jan 2027 00:33:22 +0530
Message-ID: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX8Sxj0ZbF/2zi
 /9+ZuIiCIf4vRQPncYRRoKEFDn+SW5PS0sLOLB7qParlM2hOvDaSX7tUFy4snQdKeoK52N0xE+K
 8KRlJM4RRhlYVvJ8js6SZ+jDS+qw6/M12Cr6lGKqVgyKhn2QXmAO9wk20vpZgOmFvRJYgVxTajL
 OQWOQqYUZJ5p9pjpMCy7fNFv+pPTyXf5wDH4lncEJQTJa04PWAojNxjbE5mtOXRNvDTcBhVCY/t
 nJbvYfyCafgiJZgpyCOA7tZexRtfP6JMMHVB8t1Qc7JQxwM4GRe4f4x8TyUXcn7MLiqI2GYF1cv
 6+vY2HS4nG6sm4u6kuHCj4gdL3IqrHoNsV8EsqgVIfPoH5Sci4OuVAgWEaTpFOzbGV0crrQuI+W
 CCejJMThY/9EGlEDegIFkyJJqTWnvbja9sy0su+RLNjSejCIM6l+mZm/ACCNqpGmUc2Yx0DC3WF
 cw6VWGmC+F7g7yZDg+g==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b37f88f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=NEAV23lmAAAA:8 a=p0WdMEafAAAA:8 a=21sBOZY7Fi_45plw25EA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: oqIscQdNcGixXr6JY3oDT9LtqqVMn_1B
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX0VNLTEJJwv4p
 lBTRlHwrrBEt/3wm5KfywRjf8SUUECQpx496VsEU4KTPUFMmCVnCF/S94cMOvfKP+g52asL8EnC
 vgoURbOL5bGcE3t9d9zgwPBfCR8YRfc=
X-Proofpoint-ORIG-GUID: oqIscQdNcGixXr6JY3oDT9LtqqVMn_1B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit a8576ec53c3204c6335270e7b71270da272bf56a:

  Merge tag 'hw-misc-20261229' of https://github.com/philmd/qemu into staging (2026-12-30 06:48:10 +1100)

are available in the Git repository at:

  https://gitlab.com/harshpb/qemu.git tags/pull-ppc-for-12.0-20270102

for you to fetch changes up to c3e8e4bc3e1dbec22221a2da85908c3c0add77a9:

  docs/system/ppc: Add Power12 to the pseries supported processors (2027-01-01 22:43:00 +0530)

----------------------------------------------------------------
PPC PR for 12.0
- Add base enablement for Power12 CPU
- Removal of deprecated pseries 5.x
- Misc fixes across multiple ppc subsystems

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEa4EM1tK+EPOIPSFCRUTplPnWj7sFAms39e0ACgkQRUTplPnW
j7tMzxAAowiOcVXxh4S2N0nLi1qf47pSIy+8qj5qcBKTBlQ6Y3Rs6EZ4bF+4Qasn
Q7zX9xLyMQ1OsmYgqDD9I6nFFKfHKZs4kwYxNX9llbBvGrxe1sOG6aHVrHPoBUUJ
DJ28g4Gi7wLCzpCdFriFUZKK5Yid6tsD2PfFBSxHmpdSeZp4cBDqFzqVISwOqKOR
DLCWD0tDLl6HPuewNH6PQMfWvtLO35qgYHc/y0US5xkaIwOOWdIINYR1zjOIuZLL
TuTj/gnbmUmOF8m0z6osrKNRnuvCf77XexBDYsPa2UTV/Ah8I7nNfURQjTBJhJj0
ru7BSZnpE+i2hPfoucTOlAA2WjBK3YrvXnTSfd4B+L0pSSQpKqZ2RX4Q8zQuVNsw
Zawnd7F4B4x3ZHidIk68Tv0Jd6ZR+eTVU4jheYh07EhwYO6gdPEcpJdO9mAEmuPi
YNa6dlPjVut3RdKrIipMFHUVO1ZsYc1i2iUW8WghW2uoFOhUgrjvkzvzqYhfkrzr
4DiPGEwxGd7700T89KOY/iYMlqRQUZeCfDR9Aa3VP1wUVnIKzbi8e6Oq1Xygmahx
J1dRSpGYtk54BYj/iLt6R97s3iqNON8H03YOsbi2SkufPdYrjzPvorZkP1CcEvnI
SZOxOtcSMeGZS1nXh+nJBbe2ZOzx/k4nxdZRnnIx4OFbtCoGl4s=
=HnkE
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Amit Machhiwal (5):
      hw/intc/pnv_xive: Reject TIMA accesses without a vCPU
      spapr: nested: Reject zero length buffer in H_GUEST_{GET, SET}_STATE
      target/ppc: Merge POWER10 and POWER11 exception models into POWER1x
      ppc/pseries: Add Power12 cpu type
      docs/system/ppc: Add Power12 to the pseries supported processors

Frederic Barrat (2):
      target/ppc: Add Power12 compat mode
      target/ppc: Add Power12 DD1.0 model

Michael S. Tsirkin (1):
      spapr: nested: restore SPURR, not PURR, on nested load

Narayana Murty N (1):
      hw/intc/spapr_xive: Reject TIMA accesses without a vCPU

Oscar Alejandro Sánchez Lucero (1):
      hw/pci-host/pnv_phb5: avoid re-initializing mr_regs in realize

Philippe Mathieu-Daudé (1):
      hw/pci-host/pnv: Reject an invalid PHB version

Showta Ishizaki (2):
      target/ppc: Register the 745's HID0 and HID1 once
      hw/ppc/spapr: Match the CAS PVR list terminator as PAPR requires

Thomas Huth (3):
      hw/ppc/spapr: Remove obsolete code for the pseries-5.0 machine
      hw/ppc/spapr: Remove obsolete code for the pseries-5.1 machine
      hw/ppc/spapr: Remove obsolete code for the pseries-5.2 machine

Utkarsh Verma (2):
      spapr: nested: Check guest state buffer len in H_GUEST_{GET, SET}_STATE
      spapr: nested: Fix the return codes for H_GUEST_{GET, SET}_STATE and H_GUEST_RUN_VCPU

 docs/system/ppc/pseries.rst    |  2 ++
 include/hw/pci-host/pnv_phb4.h |  3 ++
 include/hw/pci-host/spapr.h    |  3 --
 include/hw/ppc/spapr.h         |  6 ++--
 include/hw/ppc/spapr_nested.h  |  1 +
 target/ppc/cpu-models.h        |  3 ++
 target/ppc/cpu.h               | 11 +++---
 target/ppc/cpu_init.h          | 10 ++++++
 hw/intc/pnv_xive.c             |  7 ++++
 hw/intc/pnv_xive2.c            |  7 ++++
 hw/intc/spapr_xive.c           |  8 +++++
 hw/pci-host/pnv_phb.c          |  3 +-
 hw/pci-host/pnv_phb4.c         |  9 +++--
 hw/pci-host/pnv_phb5.c         | 18 ++--------
 hw/ppc/spapr.c                 | 44 ------------------------
 hw/ppc/spapr_cpu_core.c        |  1 +
 hw/ppc/spapr_hcall.c           | 12 ++++---
 hw/ppc/spapr_nested.c          | 65 +++++++++++++++++++++++++-----------
 hw/ppc/spapr_numa.c            | 42 ++---------------------
 hw/ppc/spapr_pci.c             |  2 --
 target/ppc/compat.c            | 29 ++++++++++------
 target/ppc/cpu-models.c        |  3 ++
 target/ppc/cpu_init.c          | 76 ++++++++++++++++++++++++++++++++++--------
 target/ppc/excp_helper.c       |  9 ++---
 target/ppc/tcg-excp_helper.c   |  3 +-
 25 files changed, 209 insertions(+), 168 deletions(-)

