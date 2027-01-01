Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBBD606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gab/eCMA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjd3S-00022Q-85; Fri, 01 Jan 2027 08:52:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjd3I-00020e-Gd; Fri, 01 Jan 2027 08:52:17 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjd3G-0002sX-RM; Fri, 01 Jan 2027 08:52:16 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701B0K9x2080714; Fri, 1 Jan 2027 13:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=z4y8aHlDjPj6Nr0qopzoJinxHauVEf
 Rr+QByImMG5TY=; b=gab/eCMAalEFH3sv+AMpw2S/NoDTSd83KLdcIdPSeiWNDf
 jlXZjGStWOEKdjO6ypwCec5mQnkr5o9Wd+u/Sww6RObvmk+JaDuqeAHaldQM2/kM
 lTkI9oieM1GjtzWU+pLF27hhJsAAKBXMFbhkSMlLcbbHzoWPh8QAXhkxu77l4eo4
 EeEBmbnTKI9CwHgl3G4QypkzE/FNXq78NQRkMMDCPd84QuRPOCSnY3rpG1o0nT16
 XlpYDWGlq+zeRSv9MpWLgZJkVOgc9VklkMsim13N85zGD/vNUoeCh8fR8jL3xfBu
 UcMMQmeiZ4ZTwgrcup23voH1rKhws2m6JNXT5GZg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58rd8fu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:52:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701AnPHr143103; Fri, 1 Jan 2027 13:52:10 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabkk24-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 13:52:10 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701DpC8U30540500
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 13:51:13 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8467E58093;
 Fri,  1 Jan 2027 13:52:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F3BEF5808F;
 Fri,  1 Jan 2027 13:52:07 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri,  1 Jan 2027 13:52:07 +0000 (GMT)
Date: Fri, 1 Jan 2027 19:31:38 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Utkarsh Verma <uverma@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH v3 2/3] spapr: nested: Fix the return codes for
 H_GUEST_{GET, SET}_STATE and H_GUEST_RUN_VCPU
Message-ID: <20270101192900.70788e01-4e-amachhiw@linux.ibm.com>
Mail-Followup-To: Utkarsh Verma <uverma@linux.ibm.com>, 
 qemu-devel@nongnu.org, qemu-ppc@nongnu.org, Chinmay Rath <rathc@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
References: <20261228084548.191523-1-uverma@linux.ibm.com>
 <20261228084548.191523-3-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228084548.191523-3-uverma@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MyBTYWx0ZWRfX9XuAtImOsEtE
 IdUJ3h9Pl31O7Hs5EaHycmPvQ8iFn34vb9oDEGHansFqcnHTjcJSstj9ERFg0UMH/4/9KxFpCXy
 74hM4KvwFHWkaBjOuxGzO3/wMTKqaPxMtUtdsOtXAFpEoKjz4nWgzYbneFC7ksvb5hA2vH5q0pu
 4k7UbNP9F4fVZX815K5hSae2ZyKaeWoHQWjuv9CB4e07bH+joWL+JVu2gSJLfF16mKZyW5a035u
 ojQ4z1miAyRyFANL4JYaFJ9MlMgNyL+EIf7OOXRNwXjwzvXxGncjVisFTHl731a5pidQXcYnMW6
 Kt76BIcHkOEMyqCC18q8wjdsW0VZjyN3EysWmJ4ZBoanM4Qt17Y9btBwTKiWPViiOu5W3UTh/e8
 T6L9edKBxn1DRN20Xav75YVyKfLI+PlAbEmwkjR+Jj5Q7AAoPD6meBLWInPYJYoPYhrVC/VF8u/
 r0xiviN8KnLc6vFxM3Q==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b37af8b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8 a=-8uuxt2DvGqisMKFPYEA:9 a=CjuIK1q_8ugA:10
 a=Fg1AiH1G6rFz08G2ETeA:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: qSVh31AFGPS1cf2TxEP7SZPMX5ZC_2MS
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MyBTYWx0ZWRfXxXZw2EMaDS3x
 4xqk3MDMMyJq/uowLKJIl+60VMH6wqenfgn+UtK8UjxfaO0cOVzwS+w1STSEv74vPnX3W13X+8n
 O1S29jsWHjR9qgvyTPfd7QdzJc03LFI=
X-Proofpoint-ORIG-GUID: Edk8S-XRWK6jfQz08xvXQhEru6pnRt84
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010053
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Utkarsh,

Thanks for addressing comments in v2.

On 2026/12/28 02:15 PM, Utkarsh Verma wrote:
> Instead of returning H_P3 for any kind of error in
> H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU hcalls, return proper error
> code.

Nit: we should have a newline here.  @Harsh, could you fix it while applying as
we don't really need a new version for just this?

> Additionally add the missing return code values: H_INVALID_ELEMENT_ID,
> H_INVALID_ELEMENT_SIZE, H_INPUT_BUFFER_NOT_DEFINED, and
> H_INPUT_BUFFER_TOO_SMALL (values taken from Table 180 in PAPR v10.60)
> 
> Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>

Rest LTGM.

Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>

Thanks,
Amit

