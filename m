Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF91606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KIITms70
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjWRj-0005Af-Da; Fri, 01 Jan 2027 01:49:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjWRg-0005AA-Ax; Fri, 01 Jan 2027 01:49:00 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xjWRe-0000TU-LI; Fri, 01 Jan 2027 01:49:00 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 7013U9cP2940701; Fri, 1 Jan 2027 06:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=PXRkWoZbn9MBUlCe3vdhW2lJeLfiTi
 J6TSq2WgoIGaE=; b=KIITms70hz/QXCc8xWroLllBGSVJEcmkyKezm9ELpIe50O
 SaIJmRKNtdWM91hFIXc2lJL15ALKOOpcadkCjO+7R5kusUUv7ewEbni1DBaPu2F2
 cQ6U/RXpw8ZWexooGn3FBrq5jIVm6Uk0odiGD7zMtMUo9SQigPTgmTyAt59MOups
 u8qrtwdJc9qZQ0cXe0qe2Q2A58JjO6wyxAHt6iEL80L7YHS3zwMwF0MEJJH73036
 wJT9xk/BhUmP0uoDkqWidcMxGTrBR99Y8o0twvtATS+5BMxp2EEy1IMGQ7HYmGXh
 WI7CXMO6JTkdEataI/ge6kgyqvURag+UQvA0oUig==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5344fy5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 06:48:54 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 70134Nka2000834; Fri, 1 Jan 2027 06:48:53 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595dy25-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 06:48:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 7016mpb412780212
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 06:48:52 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AD2055805A;
 Fri,  1 Jan 2027 06:48:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0563D5803F;
 Fri,  1 Jan 2027 06:48:51 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri,  1 Jan 2027 06:48:50 +0000 (GMT)
Date: Fri, 1 Jan 2027 12:28:21 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Utkarsh Verma <uverma@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v2 3/5] target/ppc: Add Power12 DD1.0 model
Message-ID: <20270101122556.0af301cb-e0-amachhiw@linux.ibm.com>
Mail-Followup-To: Utkarsh Verma <uverma@linux.ibm.com>, 
 Chinmay Rath <rathc@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, 
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org, qemu-devel@nongnu.org
References: <20261228072803.5171-1-amachhiw@linux.ibm.com>
 <20261228072803.5171-4-amachhiw@linux.ibm.com>
 <2db1c27e-e7c7-47e7-95ca-792f087cd82b@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2db1c27e-e7c7-47e7-95ca-792f087cd82b@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAyNSBTYWx0ZWRfX+Fs8aXeARj3p
 WqYzvdS4kX6pYRD4SGfq3cTtXZ4LmtssWPtbw8xtdB7p0jbA+Xg8QTImWHWyZPzXsIz2gGLL1ys
 mzniKwP3M0uBJlQhgevScskrhwOE5004beSbkq53mh6P1AfLtM5KulJbZvo69xUiA2g+KhNym0V
 mnrm9cGfE4dyM/nWpoIH6D7TvScm3r5nJSxRgMwz3OWKk/SSR13uisdHh6YavlvjbvtNT4i1kNc
 R7JMx//yPZakzqR4aNu+yN4nQ/FzepwrYDS68qMwbNFSJiRNozlfjWX7hn2FtMNlqk1ghMsq2lM
 PPm5sUzoOzMkXRoNUmSQwpWnYfxR+Ug+kdhQjIRYTiSpIlimJgSg63u3+USGmrxN+wlTtf9FHD2
 OSi0v24QcYOzmWsnMMo37hVFkmy6LDULoyi+zjyjYAauomlo+9w1bOKUF0jbK6PTJYgg1ufrX8h
 x1iy+TLmAcYX+0aexpA==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b374c56 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VnNF1IyMAAAA:8 a=ICc6C1twJ7I2iIr_eTIA:9 a=CjuIK1q_8ugA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: z-saeQwLCZ0S3QeYbcg3q6acOf7OEGwD
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAyNSBTYWx0ZWRfX7Dkaux95GM6Q
 oMohHLeRECmoV8TTS5Nwcdn3Nr2iUWH4hKRnPFrzOaJZUUZd+VH9kOwgdGnJMNbXK1hpAujDKNR
 BaKgTATVNnktBRL0o6dxvsHetpfybYc=
X-Proofpoint-ORIG-GUID: 8NfWDtk0aBNse1WIma7wHAtFO3DN1_Ki
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010025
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Utkarsh,

On 2026/12/31 12:54 PM, Utkarsh Verma wrote:
> Hi Amit,
> 
> On 12/28/26 12:58 PM, Amit Machhiwal wrote:
> > From: Frederic Barrat <fbarrat@linux.ibm.com>
> > 
> > Same inits as Power10 model for now, except for the PVR and ISA 3.2 defines.
> > 

<snip>

> > diff --git a/target/ppc/cpu-models.h b/target/ppc/cpu-models.h
> > index fcd34649dbe7..91d199d7c5c9 100644
> > --- a/target/ppc/cpu-models.h
> > +++ b/target/ppc/cpu-models.h
> > @@ -352,6 +352,8 @@ enum {
> >       CPU_POWERPC_POWER10_DD20       = 0x00801200,
> >       CPU_POWERPC_POWER11_BASE       = 0x00820000,
> >       CPU_POWERPC_POWER11_DD20       = 0x00821200,
> > +    CPU_POWERPC_POWER12_BASE       = 0x00830000,
> > +    CPU_POWERPC_POWER12_DD1        = 0x00830100,
> 
> Maybe you can make the CPU_POWERPC_POWER12_DD1 as 0x00831100 (12th bit
> changed to 1 for SMT4 small core) just like the other CPU families. The

Although it doesn't really make a difference from Qemu's perspective today, it
would make sense to keep it consistent with others.  Will send a v3 with this
change incorporated.  Thanks for the review!

Thanks,
Amit


