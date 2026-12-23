Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94D1606A33B
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=abxgQDv0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgQ3A-0000Nt-S2; Wed, 23 Dec 2026 12:23:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xgQ2c-0000LE-Hc; Wed, 23 Dec 2026 12:22:19 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xgQ2a-0001Wa-H9; Wed, 23 Dec 2026 12:22:17 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNG0GVq2356374; Wed, 23 Dec 2026 17:22:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=w87Qqy
 xfeKp4rw/iZjBz0yRpr4WTApFVZO09mZ/UhRs=; b=abxgQDv0zfMSP5VOW/siyY
 C7ps1CTst/bYSiIR1KCdfg5fYSmNOLwzrK+IKyxECS6mcT/8g1oopK/7Rd5FJ5xn
 R0z7j4X6AAUlDsWNsV2EYxctHvLwSRdzqNroUyV/MMztPpXeKYRFP+AFCdCE2b40
 sT4RPmb5sk+tVUaTjM3RkVAiuY2S43YkR4ObGAcra9saVSQs5PF+gj8oqlvwalIb
 j6g+WgSxd7GnZBFveNsAUyJ2lJaBKLLOYps4xYhKuACoxBX0KlWjTHR4RBfnjaXY
 N3DE4Emn5SIQWjEKRqkc17klgwDi8n05d/lRZ5qmQWYHLgDZBvDdYMLrdTZuDzDg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmba7e-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 17:22:11 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFqKVF1757723; Wed, 23 Dec 2026 17:22:11 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgh2g8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 17:22:11 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BNHMAB733489630
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Dec 2026 17:22:10 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E94E658060;
 Wed, 23 Dec 2026 17:22:09 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 03E385803F;
 Wed, 23 Dec 2026 17:22:08 +0000 (GMT)
Received: from [9.43.77.64] (unknown [9.43.77.64])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Dec 2026 17:22:07 +0000 (GMT)
Message-ID: <bbaef518-bae9-471e-b28d-dd8650c25d8f@linux.ibm.com>
Date: Wed, 23 Dec 2026 22:52:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spapr: nested: restore SPURR, not PURR, on nested load
To: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org
References: <2b5bcebaa21183197c1a28e6d89b946abc421996.1798046118.git.mst@redhat.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <2b5bcebaa21183197c1a28e6d89b946abc421996.1798046118.git.mst@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NSBTYWx0ZWRfX82meBnFQfLg7
 E0LeYqbQDS0lTilP1zAJ64BxTbs70nmsuuOKvwuc3BmS6dGzhCOfx+JyjzrDE9Dt8s/Osy+6Fgz
 dgOwupTVHG/8Eotd8GrpW4HUfLPphMIKDxny7aePu6Ng1mC0aSb8m+3thWvc4so5Fuwt+EzwqpU
 bVboG8vRIVvyy67XHW1gTUPRMWL61lRQI5Y+/u8SPZ+5mbwj0W45MlKfruwJR07azHMmOqbzrIC
 6AL/0fBoAeS9VH8b2H8vew1DiBYnfLDznsExDxcmHsbSVVAvrFX7ZrrlXs3JUzWuIDGcYs09bzh
 BdpnTkk/R2V5YnHr29pgbMJbMKYe5B/vs3iM+a+Db4UaUCRebA08otbS8UHjiIZY0+TiPwR4oet
 KEsFwx/W5oDQXhAVRtN2mqhypuPv1yJJJhRuaycbcmGZdrrv7C4YGv8DNiEhUFCZdFUzJuut2v5
 yow0HOOOvfh7+9zIWxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NSBTYWx0ZWRfX1mcAFD092UeQ
 W4EjPmmUz029T4PqLAO3PlAJz+psS1VN9n6UcfBjIgjMU9w+YDhAEPff6wC7tEaMWKnace7Alrx
 UOPG46PNL8mI5RIgqfIlZ51HSIjBdiY=
X-Proofpoint-GUID: a5tNy6OyUR_0sdMgVWHuPdHgZJy-ai8G
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2c0344 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VnNF1IyMAAAA:8 a=20KFwNOVAAAA:8 a=prPJF6_I5lJQNl-T1DQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: LJn-oU7_f8eeJFdlQ1jrsv2ez4wmFXDQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230065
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 23/12/26 10:48 pm, Michael S. Tsirkin wrote:
> There's an obvious copy and pase typo in nested_load_state: it stores
> the saved purr value into SPURR instead of the saved spurr value.
> 
> This was observed by the kvm-unit-tests sprs test, which
> writes distinct PURR and SPURR values before entering a nested guest and
> asserts each is preserved across the world switch: SPURR comes back
> holding PURR's value.
> 
> To fix, load SPURR from the saved spurr field.  Now both registers
> are preserved independently across nested entry and exit.
> 
> Fixes: bb23bccebc7f ("spapr: nested: Extend nested_ppc_state for nested PAPR API")
> Cc: Harsh Prateek Bora <harshpb@linux.ibm.com>
> AI-used-for: debug, code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>   hw/ppc/spapr_nested.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
> index 10cf634da19..60688d703d4 100644
> --- a/hw/ppc/spapr_nested.c
> +++ b/hw/ppc/spapr_nested.c
> @@ -268,7 +268,7 @@ static void nested_load_state(PowerPCCPU *cpu, struct nested_ppc_state *load)
>           env->spr[SPR_DAWRX0] = load->dawrx0;
>           env->spr[SPR_CIABR] = load->ciabr;
>           env->spr[SPR_PURR] = load->purr;
> -        env->spr[SPR_SPURR] = load->purr;
> +        env->spr[SPR_SPURR] = load->spurr;

Reviewed-by: Harsh Prateek Bora <harshpb@linux.ibm.com>

and Queued.

>           env->spr[SPR_IC] = load->ic;
>           env->spr[SPR_VTB] = load->vtb;
>           env->spr[SPR_HDAR] = load->hdar;


