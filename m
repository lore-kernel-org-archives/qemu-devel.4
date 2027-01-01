Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC9606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AZdCV4jr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjc0h-0006B8-Rk; Fri, 01 Jan 2027 07:45:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adityag@linux.ibm.com>)
 id 1xjbCR-0004hS-2x; Fri, 01 Jan 2027 06:53:35 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adityag@linux.ibm.com>)
 id 1xjbCP-0000OE-EO; Fri, 01 Jan 2027 06:53:34 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0ENw2080072; Fri, 1 Jan 2027 11:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=MQtaeh
 DsZz9nhqssjqCF1UXOkk6ysiTBiV9EEByAK8s=; b=AZdCV4jrG0TTNqdu4Xy9ZG
 JUnObCpYzsnLXAZ51Xf8KmkGm1k9jUZFnTftY2/sdIgiClINHUhcZfV/q94xZmz2
 Thsuqx99IUM2c2FIKK4FFJM7wfIfNDAEx7O0tCzb9I2rRcpRJT8XFMJj2p6OfMhb
 u7jvkTkdT/0Q2BdZsniTmXpKC299rhFA8Y3OEj9ySpR8Mr/KjFNxV/ZWEfh/aGH9
 Z1nmE65piLylPjaE1wGM8cxnAaE0OfV0zaaWsKpsebBWSQvG2BqB9p6TWnZcCycV
 lWq6xTyClai1fUmsjkxJp9JE/VJVcKPK/iW8fYYxOTlUK30Q2ZNa6LrElYxhqyXA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rcynm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 11:53:22 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AnLjF3175685; Fri, 1 Jan 2027 11:53:21 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jx7g9rknc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 11:53:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701BrKeX29033042
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 11:53:20 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A564C58056;
 Fri,  1 Jan 2027 11:53:20 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0546E58052;
 Fri,  1 Jan 2027 11:53:18 +0000 (GMT)
Received: from [9.39.26.200] (unknown [9.39.26.200])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 11:53:17 +0000 (GMT)
Message-ID: <dd6a245d-4a85-4ce2-8d72-86dae88d1025@linux.ibm.com>
Date: Fri, 1 Jan 2027 17:23:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/pci-host/pnv_phb5: avoid re-initializing mr_regs in
 realize
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org
References: <20261225-pnv-phb5-mr-leak-v1-1-0d0c49a4c56d@gmail.com>
Content-Language: en-US
From: Aditya Gupta <adityag@linux.ibm.com>
In-Reply-To: <20261225-pnv-phb5-mr-leak-v1-1-0d0c49a4c56d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA0NSBTYWx0ZWRfX8k1PkjCiVpCy
 D+48lDOXHZ5Ey7h3vsfwtjnyM7L3nri/oFdVlHXAHsMuu/dDJ2amxwVTchNwSsvti8B1BgJwOsX
 c7NVWAhtg7ao96emgJwV6ibN5Bi9v/qSe6pF8TrEALxYnKPefFvil93Orf0hx+Zngj5oMLaJo2d
 lPoe/FXaDwD3bbv1rWPJcWObGbwUIclLmQOdtCQF8eF2V9UT3EJRpsh/9fNbyz+fjngDVjz5xhU
 0Y83r+hIWIlKQ0JQL2AHXeAIRtppZ9uJ9qj3kb1AtWfQJStYqjo0Wftf6yoqRKMyqDF1LwwgP+z
 eAsDG6nhpR2oZnjpKsRgMHtkwoM6dylTX8p4HvdnBY4W5MC3HMBfUMut8+/+UIo6Xp38LJ3EBba
 xVyCq6munj5OlvoPUZP288tMme+fEcNs5Nk5MYm/eb86zEA0BmAblkHnLcYDFv8gEa7qDFZfaG9
 PxcrqJTRfpX1x4zxj5Q==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b3793b2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=u8KJv84OpUvCFE9O6cEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 2TgFarEU2Ytjvu8tw4Er0phFaMTvXl6H
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA0NSBTYWx0ZWRfX3PnPaZ6uSV1S
 AziwHr0bkg8uY4FrU4bTB1E2G9AAagNFwhm7JwMwrMn56OkDtqwz5Hui0iXRGLSNriYtGas2kHh
 amN62I+FRI93aUJ8kcppA97N9LS9rDM=
X-Proofpoint-ORIG-GUID: _q9lWXf3JFcURkKTGaZv8_bpESrnj12N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010045
Received-SPF: pass client-ip=148.163.156.1; envelope-from=adityag@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Jan 2027 07:45:28 -0500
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

On 25/12/26 16:11, Oscar Alejandro Sánchez Lucero wrote:

> pnv_phb5_realize() calls pnv_phb4_realize(), which already initializes
> phb->mr_regs via memory_region_init_io() with pnv_phb4_reg_ops and
> registers it as a QOM child of the PHB. Re-initializing &phb->mr_regs
> immediately afterward with pnv_phb5_reg_ops overwrites the MemoryRegion
> struct without finalizing the first instance, leaking its QOM property
> hash table and name string (852 bytes across 6 PHB instances on
> powernv10) and leaving a dangling QOM child property.
>
> Store the register MemoryRegionOps and PHB version in PnvPHB4Class so
> pnv_phb4_realize() initializes phb->mr_regs once with the proper ops
> and name for both PHB4 and PHB5, and drop the redundant
> pnv_phb5_realize().
>
> Fixes: ea87cc5e3cec ("hw/pci-host: Split PowerNV PHB5 code from PHB4 files")
> AI-used-for: code
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Thanks for the fix, Oscar. Looks good to me.


Reviewed-by: Aditya Gupta <adityag@linux.ibm.com>


Thanks,

- Aditya G


