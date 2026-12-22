Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BF0606A33C
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JkU4Icbv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxyS-0000sh-Vq; Tue, 22 Dec 2026 06:24:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxyR-0000s8-5b; Tue, 22 Dec 2026 06:24:07 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfxyO-0000Ma-U1; Tue, 22 Dec 2026 06:24:06 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9UNJL210433; Tue, 22 Dec 2026 11:24:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=XJKN2E
 KJ3NTcibFR0pIqfA62CMAue7sqcjTRnwell6M=; b=JkU4Icbvb41SUqqiqRQ8KT
 8Q5tLnuq09uDxsjZ5LNI+Cp4z2PW14bmeH4ZyvH/O69+OwS/bEt2DPVJ71qklbIr
 iNTInIWVnXXyjH8KkqMF9LOyn/QmBQuQ7DpawuDlJZzJnSPQfmm5u23ZNcpp/cee
 AEPzM5masevANKckBdjOsIGn8U+gFoYhEZoxfSq2cq4MNns8sVaM5mr4cMtaD2z4
 m6tvGVqesgvAgj8G6jVWT5RTllbM335KNP/UEX89UeF6IwCWh2Rz3DKpF1YJDmrk
 ql0hUIx4P4KRYarQnJHymohUEUYL+sWdaw0KcOhX2lUgYD0kotfSNIDRPu5hscWg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp55pyg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 11:24:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9JYFG4005291; Tue, 22 Dec 2026 11:24:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgjeb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 11:24:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMBO04Q29360852
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 11:24:00 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AC37358057;
 Tue, 22 Dec 2026 11:23:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A7D1358058;
 Tue, 22 Dec 2026 11:23:54 +0000 (GMT)
Received: from [9.124.210.80] (unknown [9.124.210.80])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 11:23:54 +0000 (GMT)
Message-ID: <b529cbeb-b429-41bf-8037-9cd25d0bf304@linux.ibm.com>
Date: Tue, 22 Dec 2026 16:53:53 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: Shivaprasad G Bhat <sbhat@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, mahesh@linux.ibm.com, sourabhjain@linux.ibm.com,
 adityag@linux.ibm.com, npiggin@gmail.com, harshpb@linux.ibm.com,
 alex@shazbot.org, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
 <ea2a1c05-8a6b-4886-be0c-b2745cf8f1d6@linux.ibm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <ea2a1c05-8a6b-4886-be0c-b2745cf8f1d6@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX/nbB+8VObSNU
 Btm+txyD+9DzBJPJh/buL5Bfed1ofazOdQhTrlh1kU50v8JNUjLTyIbmBo/SVs31UI/GxVJ7ruC
 0bIgnMDKLMrPf+IhCllPt7Y294JJYBQ=
X-Proofpoint-GUID: Oapne96EU4jEgA9B_XMQnoyB3m5dNrRm
X-Proofpoint-ORIG-GUID: CkE15OXKNRwE98llWcqwOAEFDZuUKSTE
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2a5dd2 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=KCH8UmAz2LJlGCoWNg0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX65Iih0zb6MiI
 C2QIcCCF0q7NhNqtSKk+peoduXAQ/dh8KTnaSsuG4vnWZ77VB7Kiy44J81F0Ar5xdV9GtpMFcQa
 S3LdaFAIf0OBqi1BY55zon2+UXmoj0oVBvBoCui8GCmkmWoBFAOh6ENfOpTvQYqpFQ5jHv3cqsv
 pD5/f0wHhor4YuhpcL53d7SZ58Fj2CECoBcm0oOg627Is6dMLyz5hI0y021JC1AvmEqF5yuXm7x
 m0P234X5FlNdkjF7jQq7WHXvvsuk2Iw0KBQ9oEYPJGoJ7gbv8CvCZY2wNi2w6pvdEHPinwPSXzR
 v80f78lOnj8DvgZgC5+qBRSZqSKcQRqJMbQ5LsLt6pjSsRN8lM8IkrM2GyRj3eCAnHVOmYDbRgy
 aj+WfoF/8XoPkWeN+iZEfRtAcv6QuVD8hqAeIaG+i5XKeRnbd046ArHXS21pX1dXybkkI1J6DhA
 +4OWdJLkVam49dSOvsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, Shiva, for testing the series on both pSeries and PowerNV.

Thanks to Cédric for the suggestions to simplify the VFIO
changes and recreate the BAR mappings after successful PE
configuration.

With these changes, repeated EEH recovery on BCM5719 and NVMe
recovery on PowerNV have been successful, with BAR mapping
restoration verified on BCM5719.

I have posted v5 here:

https://lore.kernel.org/qemu-devel/20261222111852.22209-1-nnmlinux@linux.ibm.com/

Thanks,
Narayana Murty.

On 18/12/26 12:25 PM, Shivaprasad G Bhat wrote:
> 
> 
> On 12/15/26 6:42 PM, Narayana Murty N wrote:
>> Enhanced Error Handling (EEH) is an existing POWER platform feature
>> for detecting, isolating and recovering from PCI errors. EEH operates
>> at the Partitionable Endpoint (PE) level, where a PE represents an
>> isolation domain that may contain one or more PCI devices or functions.
>>
>> Unlike PCIe AER, which provides standardized PCIe error reporting,
>> EEH provides platform-specific error isolation and recovery through
>> firmware interfaces, RTAS on pSeries and OPAL on PowerNV.
>>
>> For VFIO passthrough devices in a pSeries guest, the guest EEH
>> subsystem drives recovery through RTAS (Run-Time Abstraction Services)
>> calls. QEMU implements these RTAS services and forwards the recovery
>> requests to the host through the existing VFIO EEH PE operations.
>> The guest device driver participates in recovery through the standard
>> PCI error recovery callbacks.
>>
>> The Linux EEH documentation [1], PCI error recovery documentation [2]
>> and QEMU sPAPR documentation [3][4] provide further details.
>>
>> This series addresses two issues in the existing sPAPR VFIO EEH
>> recovery path.
>>
>> 1. MSI-X shadow preservation:
>>
>> On pSeries, QEMU maintains the MSI-X messages programmed through
>> the ibm,change-msi RTAS call in its software shadow.
>>
>> The existing EEH pre-reset path calls msix_reset(), which clears
>> this state. Since the guest EEH recovery sequence does not necessarily
>> reissue ibm,change-msi, the MSI-X message address and data required
>> for interrupt restoration may be lost.
>>
>> Preserve the MSI-X shadow by clearing only MSI-X Enable through the
>> normal PCI configuration-write path.
>>
>> 2. BAR mmap handling across PE reset:
>>
>> For devices where the MSI-X table is excluded from direct mmap,
>> the BAR can be split into multiple mmap-backed subregions.
>>
>> Testing with a VFIO-passed-through BCM5719 device showed that
>> restoring direct BAR mmap access after VFIO_EEH_PE_CONFIGURE could
>> leave the device inaccessible again during guest driver resume,
>> while keeping BAR accesses on the VFIO region read/write path
>> allowed recovery to complete.
>>
>> The previous revision disabled these mmap subregions persistently,
>> but retained the underlying host mappings.
>>
>> Following Cédric's review, this revision releases the existing
>> BAR mappings instead of retaining them in a disabled state.
>> The VFIO region read/write path remains available, subject to
>> the device's recovery state.
>>
>> Direct BAR mmap access remains blocked for the lifetime of the
>> VFIO device object, as a safe mechanism for re-establishing the
>> mappings following EEH recovery has not yet been established.
>>
>> Relationship with generic VFIO PCI error recovery:
>>
>> Shameer's proposed VFIO PCI error recovery framework [5][6] introduces
>> host-driven PCI error recovery and recovery state notification to
>> userspace.
>>
>> The existing sPAPR EEH mechanism already provides platform-specific
>> error isolation and guest-driven recovery through VFIO EEH PE
>> operations and RTAS interfaces.
>>
>> The subsequent RFC v3 [7] also excludes EEH-enabled configurations
>> because their recovery callbacks do not provide the locking guarantees
>> required by the proposed recovery implementation.
>>
>> This series is therefore intended to fix MSI-X shadow and BAR mapping
>> handling within the existing sPAPR EEH recovery path, rather than
>> introduce another PCI error recovery mechanism.
>>
>> Patch organization:
>>
>> Patch 1 provides a generic VFIO helper to release and persistently
>> block direct BAR mappings.
>>
>> Patch 2 uses this helper in the existing sPAPR EEH pre-reset path
>> and preserves the MSI-X software shadow.
>>
>> Testing:
>>
>> The series was tested on both pSeries and PowerNV platforms with
>> VFIO-passed-through PCI devices in QEMU/KVM pSeries guests.
>>
>> 1. pSeries (POWER10)
>>
>>     Host platform: pSeries LPAR
>>     Processor: POWER10 (architected)
>>     Guest platform: pSeries
>>     PCI device: Broadcom BCM5719 Ethernet controller
>>     Guest driver: tg3
>>
>> Without the fixes, EEH recovery reports success for the passed-through
>> BCM5719 device, but the network interface fails to recover its link:
>>
>> <snip>
>>      EEH: Beginning: 'resume'
>>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>>      EEH: Finished:'resume'
>>      EEH: Recovery successful.
>> # ethtool enP1p0s1 | grep Link
>>          Link detected: no
>> </snip>
>>
>> With the series applied, EEH recovery completes and the network
>> link is restored:
>>
>> <snip>
>>      EEH: Beginning: 'resume'
>>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>>      EEH: Finished:'resume'
>>      EEH: Recovery successful.
>>      tg3 0001:00:01.0 enP1p0s1: Link is up at 1000 Mbps, full duplex
>>      tg3 0001:00:01.0 enP1p0s1: Flow control is on for TX and on for RX
>> # ethtool enP1p0s1 | grep Link
>>          Link detected: yes
>> </snip>
>>
>> 2. PowerNV
>>
>>     Host platform: PowerNV (POWER9)
>>     Guest platform: pSeries
>>     PCI device: VFIO-passed-through NVMe controller
>>     Guest driver: nvme
>>
>> An EEH error was injected on the host for the passed-through NVMe
>> device. The error was detected and recovery completed successfully.
>> Following recovery, the guest was able to resume filesystem mount
>> operations and successfully unmount the filesystem.
>>
> 
> I see the patches recover the nvme card at L2 level running on both
> pSeries and PowerNV after EEH.
> 
> Tested-by: Shivaprasad G Bhat <sbhat@linux.ibm.com>
> 
> Thanks,
> Shivaprasad
> 


