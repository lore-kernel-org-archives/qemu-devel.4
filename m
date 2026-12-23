Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297FC606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iArN5ZNy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRrt-0008IM-TZ; Wed, 23 Dec 2026 14:19:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xgRrU-0008CL-Oh; Wed, 23 Dec 2026 14:18:57 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xgRrS-00063l-Oa; Wed, 23 Dec 2026 14:18:56 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNG0BiI2356287; Wed, 23 Dec 2026 19:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2WC1ml
 xl6iQmp6T5qfSZ6oga+ddbVN6GAq7QT7XsfNM=; b=iArN5ZNyat9gFhTJAvRyt6
 esAWQaT8UJIhl9bhXMk+sofg2MXTT/TkzWkcWmnvkxJCm8AeynrmQ/gqPtcG8B1A
 kOHEckgwXk9IkHSuNED4bDPJvY67e1UbkqiBrBmDdz4eSMTGkfCJRVhrhW51Q5/B
 t4VO4304SMGz+sAelKasmRdyApe0ftxubkodeFQWJmz7tgfffpPvjqFqyL+4UUuR
 0Dv2VHO2+QsNrK8R5VV4mgdSD/Pg/awd/IGHgXgaJC1lJjvICgGF6daSYqYoKgvR
 pB6CpgSzIqN5gxxBwR0z6ImyVOlabEgXt4kQ2sRa11RGvsHu18NakDBGNA8Q8EFw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmbraq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 19:18:43 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpEEv2490521; Wed, 23 Dec 2026 19:18:42 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g43uh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 19:18:42 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNJIeI29699920
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 19:18:40 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A89AD58055;
 Wed, 23 Dec 2026 19:18:40 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 30D8D5803F;
 Wed, 23 Dec 2026 19:18:36 +0000 (GMT)
Received: from [9.43.77.64] (unknown [9.43.77.64])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 19:18:35 +0000 (GMT)
Message-ID: <e6c549ee-555f-4fe4-bbd9-08448997dce2@linux.ibm.com>
Date: Thu, 24 Dec 2026 00:48:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] target/ppc: Add Power12 exception model
To: BALATON Zoltan <balaton@eik.bme.hu>, Chinmay Rath <rathc@linux.ibm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Frederic Barrat <fbarrat@linux.ibm.com>, Aditya Gupta
 <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
 <20261223061629.35016-3-amachhiw@linux.ibm.com>
 <3956ac43-2bda-8219-3410-3a118d891891@eik.bme.hu>
 <20261223235020.89433899-74-amachhiw@linux.ibm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261223235020.89433899-74-amachhiw@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3MyBTYWx0ZWRfX3eeEP5XXXRUD
 BImvZCQ4/hk0KSvo6kqss+cNSYRbD9SWJliOAOrbSZFYAY1L9c5QOixC0F/Mvn9XWm/sXjORr4a
 JEcxvA01Nn+SjsH8ZXuATuZ35HR8HioIbxU8LX06DkQrhCRnqwmqhg8jWgL0rEz+XsFXKXvkokk
 iqLXtTbvP4s26mDNOyG61F4cCabhUU3ibtGSoji15mQZnCxGIdCzE04rL8ciWeSH2epY3B6k6rT
 c7NmXSMbhMLYiUROVF/FGjmIOn3+IktfyC39ug5hvnGrplxBwM0i9x7PHIKsruK2nmbhZCcfzTM
 smyeMXKqqSm71GbJCGM5zKll3ht5TMFQaNc9TKZxwFugyOkGkc3XIXexM/DbmduxPcJse0JfxEN
 1EJzNO9gkPYP9Qz3g08w51ym0K0OpJ8sVv/oEVjdastRohs+N+zswdY4pf0G4QOEnFqVCRi3bSD
 no2teZCVCpQMH6FBXAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3MyBTYWx0ZWRfX7UGBI+lBnGf6
 AVae+lxjb8jGJJMM4E6VR+MN47urCGKGOH7BdLWSvmOceD2v9kOS6siuGCLBBYqaL0ByV6SlQsm
 801R+jthp5svsKS/kiY/2eYTAD/OI0E=
X-Proofpoint-GUID: FnnI4YDvHCju8iAQEFMAuoNLM4q7USuo
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2c1e93 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VnNF1IyMAAAA:8 a=H11_jPWphvg5OlPnXPgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 3ceoW7uSFpoTxx2LTJDJUtnilaknBTSk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230073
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 24/12/26 12:02 am, Amit Machhiwal wrote:
> Hi BALATON,
> 
> Thanks for the review.
> 
> On 2026/12/23 01:34 PM, BALATON Zoltan wrote:
>> On Wed, 23 Dec 2026, Amit Machhiwal wrote:
>>> From: Frederic Barrat <fbarrat@linux.ibm.com>
>>>
>>> Add the POWERPC_EXCP_POWER12 exception model, same as Power10/Power11,
>>> and handle it wherever the Power11 exception model is handled.
> 
> <snip>
> 
>>> @@ -222,6 +222,8 @@ typedef enum powerpc_excp_t {
>>>      POWERPC_EXCP_POWER10,
>>>      /* POWER11 exception model           */
>>>      POWERPC_EXCP_POWER11,
>>> +    /* POWER12 exception model           */
>>> +    POWERPC_EXCP_POWER12,
>>
>> It's up to you but if there's no difference in the exception model why add a
>> new constant for it? I think we could also remove POWERPC_EXCP_POWER11 and
>> just use POWERPC_EXCP_POWER10 for Power11 and 12 until this will have
>> differences modelled rather than adding a new constant for it which is just
>> repeated everywhere where POWERPC_EXCP_POWER10 and POWERPC_EXCP_POWER11
>> appears. (In fact even Power10 seems to reuse Power9 exception handling so
>> maybe even POWERPC_EXCP_POWER10 is not needed.) I think a POWERPC_EXCP_*
>> constant means a family of CPUs with similar exception handling like the
>> other ones which are shared by multiple CPUs so unless the Power12 has
>> something unique that needs a new constant to differentiate I don't think we
>> need a new constant for it. Currently there seems to be no branch or check
>> for POWERPC_EXCP_POWER12 that is not shared with POWERPC_EXCP_POWER9 as far
>> as I see.
> 
> You're right.  I added the constant to follow what Power11 did, but there's no
> Power12 exception behaviour that differs from Power11 today, so it is just
> another alias repeated in the case lists.
> 
> I can drop this patch in v2 and have Power12 use POWERPC_EXCP_POWER11.  If
> Power12 ever needs its own exception behaviour, the constant can be added back
> then.
> 
> @Harsh, what are your views on this?
> 

Ideally, we could just have POWERPC_EXCP_POWER1x like we have 'x' suffix
for some of the other CPU families. I think we can just merge the
_POWER10 and _POWER11 into _POWER1x as a prep patch, which would also
fix the gap in ppc_cpu_dump_state, and will just work for P12 as well.

regards,
Harsh

