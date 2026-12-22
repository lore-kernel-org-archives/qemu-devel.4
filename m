Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7992606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iF0yVfDy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg4bg-0006Y3-AD; Tue, 22 Dec 2026 13:29:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xg4bD-0006NW-OY; Tue, 22 Dec 2026 13:28:40 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xg4bC-0003Z6-4W; Tue, 22 Dec 2026 13:28:35 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMHULuY1215473; Tue, 22 Dec 2026 18:28:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Isqudk
 j1Lfgy4zpsKzNyA5nFNA3xcZR8YW7KmdKh5pQ=; b=iF0yVfDyxH7138IztuoJGn
 UIsGWQ5hkbQi14KqLGRsrZxS+hdSUa1QDZVOVaQfDgwwuKM+CfxrLU4CzqYmMQKl
 FNLyDd73idCb4E16NJbolVeLbncp+dOXDlqu3gRJ3LK799eZMIFjkg4DXCd50n3b
 ZVAUoIc1HhTfMJ3LzP4vQmCDWwVVmiJNmRO+5Eo8nj45fh0I4vvH7yv3Sa0mz5bC
 LYD3VlPKbA9aXWW7N/zLpfJHDNWnlcGThybptV/0WSPVj+M0AFo8hBr4A8qVAqeE
 0DpMw/UX0ixKJZv7+p+CgHnzdYW+U5I9W1KB00n1Q1nzEhY1a9e+7c/MwA+V/9qQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp57bp5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 18:28:31 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMH5tI5312404; Tue, 22 Dec 2026 18:28:30 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvhv04-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 18:28:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMISTut9568886
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 18:28:29 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 04DBA58057;
 Tue, 22 Dec 2026 18:28:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 24E7F58061;
 Tue, 22 Dec 2026 18:28:27 +0000 (GMT)
Received: from [9.61.150.217] (unknown [9.61.150.217])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 18:28:26 +0000 (GMT)
Message-ID: <88b058bd-f822-40c9-b4f5-fb50bdf8f58a@linux.ibm.com>
Date: Tue, 22 Dec 2026 23:58:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] hw/ppc/spapr: Remove obsolete code for the
 pseries-5.x machines
To: Thomas Huth <thuth@redhat.com>, qemu-ppc@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-devel@nongnu.org,
 Gautam Menghani <gautam@linux.ibm.com>
References: <20261201075536.40736-1-thuth@redhat.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261201075536.40736-1-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX0+2ugMhkgsSn
 vY1jEc5piixAUz/GmvF4geMJ5OqIWR869c37/sZWKdslw3mGnXNAmemEIomlx3idLjVthKPB2br
 lrbVs/X6l4f4JMrh6ZDJmITUbUFqHPo=
X-Proofpoint-GUID: H_YaS3pfqzo8QwGsz4ls4SSlNNDmUV5f
X-Proofpoint-ORIG-GUID: ySbEg5VAzDtplvPnJHDwZOXRqsT8SqaI
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2ac14f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=6U8zT5IhnXhtquXyEWUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX7GyUGctI2rQt
 0lZFYCnLmj3o15FIhwMadG7xHxjKTfl+preUczYoObhFs48lV4i4tJ3uBT6FRTWSa100BWPWFlx
 0+N464Y67FFoWYhJjj879nVPj87Qw5Hqw9u92yG9vqdU+MbGy7OhZ3xzPN3wGyspmuNfMYAE48h
 HzxIrkk3kkvtk8bTMLRaBRoLgtfxeRtDz4N8bZ1SNXzXLYbOfe9KXtresj9P/R/UJiY7+nzprZK
 cDPg93n6Nck+K/U6VPnpAIkJKp0TUlaA2SxKebUJG6sZ6dGMaQ2snt5xTKV2JRLKNeOvzv8OW6k
 QDlWtZMDiPQpj3o5t+WJOT0U9zg4BEIl2c6cLHqAVB6BaidY1vnaMbucZnZUu+f2aCNOOy7LAwY
 Blyl89IaG6Y1Z1/924xrLLD0dfYMLRtJkviAPjGc1B6ufLegicQv4NuqXyD60YJR+4k4I9xi9J1
 Qh7PjKpHsMrB20fMY6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055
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



On 01/12/26 1:25 pm, Thomas Huth wrote:
> The pseries-5.x machines have already been disabled automatically
> since they are older than 6 years. We can remove the related code now.
> 
> Thomas Huth (3):
>    hw/ppc/spapr: Remove obsolete code for the pseries-5.0 machine
>    hw/ppc/spapr: Remove obsolete code for the pseries-5.1 machine
>    hw/ppc/spapr: Remove obsolete code for the pseries-5.2 machine
> 
>   include/hw/pci-host/spapr.h |  3 ---
>   include/hw/ppc/spapr.h      |  2 --
>   hw/ppc/spapr.c              | 44 -------------------------------------
>   hw/ppc/spapr_numa.c         | 42 +++--------------------------------
>   hw/ppc/spapr_pci.c          |  2 --
>   5 files changed, 3 insertions(+), 90 deletions(-)
> 

Queued to ppc-next, thanks!

