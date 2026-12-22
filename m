Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5EA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=raW8zgrn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftYL-0000Qk-SM; Tue, 22 Dec 2026 01:40:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xftY9-0000O9-IG; Tue, 22 Dec 2026 01:40:41 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xftY6-00018g-PW; Tue, 22 Dec 2026 01:40:40 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5UNsD3844592; Tue, 22 Dec 2026 06:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=3b0yelDGwcoUWTC9pDghfihn/88aks
 va80pXb5l2ZwU=; b=raW8zgrnKdX5QeW/Pm5qWnutjYDXRioUjeak1DIHe60CF6
 z8jOOmllG/Nd6tRoYttH8GKUd5bXygn8z+56Q/pWgasfjKYX2om1rMGxfRlnqQ9k
 ZAQvj+Bpw6hrxBDnwPXycLOQr8YN9pbS7ll7fNJctzHi9MoJEHPXdI046Tpf5rQU
 gAdogkMw7AOylomZ3+ZWtFOHQPNGMMNnv6Noh+LV8HdYvplLKgtcTZvEXlir3x6n
 3pPpXuExDHB4iUqH/zF4IQBgHWAdaCFy5TApByY9Xa0X0BT8eulq5izLmCxxkR7K
 fHwawzy2+e+0flyGyY0q/k0DdUssOFldhRP3Mkjw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp54spx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:40:35 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5YIGC308411; Tue, 22 Dec 2026 06:40:34 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xyfekn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:40:34 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BM6eXVO33358428
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 06:40:33 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 396AD58059;
 Tue, 22 Dec 2026 06:40:33 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A593C58066;
 Tue, 22 Dec 2026 06:40:29 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown
 [9.124.213.21])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 22 Dec 2026 06:40:29 +0000 (GMT)
Date: Tue, 22 Dec 2026 12:10:23 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v2 2/2] hw/intc/pnv_xive: Reject TIMA accesses without a
 vCPU
Message-ID: <ayobSnM6Y0UvMS4c@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
 <20261221132249.65662-3-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221132249.65662-3-nnmlinux@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX9v7idwWCNuSr
 VOFMwDJqREyGfBxaZ49j9yeQdhHaYSPk2m9NQrh2EYQ+ZoASwvBmXoo6UnNSYcoI9twLP5WhzOF
 /vA3SiiYYANr+ngiS3F4On8e2dN2oeg=
X-Proofpoint-GUID: vGRLVaqbXtkNtpSeIgqnhMKiJZSEVlOV
X-Proofpoint-ORIG-GUID: 2IZEHPA-bnyh85PI0-_cLP9l81li5RuR
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2a1b63 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=gtncqY-tckd8oMOl8I8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX+6Q2AhAPxBai
 AQziQBV6Q8w0woXw56Eh+ZcJKdYgOmN227i3wJzuhFcwHPwqbE3MBJnU3eNfyE8BanyhxcitMM5
 AK1Sv1jUuTFsRd7rGNjs3YRkrXWpK9Y/nhyOnQDKJGFnMA/9OioUV+TkBjHfX0xbyqcjIe+WAad
 P8URahuB6AvK7IJaUZebMXcmx9eqH8KUJ+KdJVpqfZPzgi70KyEYIu38GAkTCSLDUtsF3lzQXP6
 6gCoVjPUGdpT81kLxBpwsXoazGWlMxn0WrLOujrbBvzZomZaNkXclrdlmREi/8y8ZEqiOmJDdT1
 zcZW0UwkU8m0MYIAOPhRsEwq3+BH37SUiaiGK53qTHzHEtjAUWJtk506xVOEwYtgETGG12yJWv0
 M9JJzYFF9mGkodukSy3UX0VdZLMTAno1rwC/AzwGh58+1GjCRvUVVgYs16qxal6+ytpzn2tUuah
 guofuyyI6n4dRZEDKXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220016
Received-SPF: pass client-ip=148.163.156.1; envelope-from=gautam@linux.ibm.com;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 06:52:49PM +0530, Narayana Murty N wrote:
> From: Amit Machhiwal <amachhiw@linux.ibm.com>
> 
> The PowerNV XIVE and XIVE2 TIMA MMIO handlers use current_cpu to find
> the thread context, as the spapr XIVE TIMA does. Once CQ_TM_BAR is
> programmed through XSCOM, the TIMA is mapped into system memory and a
> TIMA access made outside a vCPU context, such as through qtest, hits a
> NULL current_cpu in ppc_cpu_pir() and crashes QEMU.
> 
> Add a MemoryRegionOps.valid.accepts callback to pnv_xive_tm_ops and
> pnv_xive2_tm_ops to reject accesses without a vCPU before they reach the
> TIMA handlers, while leaving normal vCPU accesses unchanged.
> 
> Reproducer:
> 
>   writeq 0x000603fc10084048 0xc006030203180000
>   read 0x0006030203180000 0x4
> 
> run with "-machine powernv -accel tcg -nodefaults -display none -qtest
> stdio".
> 
>   Before: ../hw/ppc/ppc.c:1538:18: runtime error: member access within
>           null pointer of type 'struct PowerPCCPU', core dumped.
>   After:  The read is rejected and QEMU exits cleanly.
> 
> Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>  hw/intc/pnv_xive.c  | 7 +++++++
>  hw/intc/pnv_xive2.c | 7 +++++++
>  2 files changed, 14 insertions(+)
> 
> diff --git a/hw/intc/pnv_xive.c b/hw/intc/pnv_xive.c
> index 13ac2c6ccb..ba1375c323 100644
> --- a/hw/intc/pnv_xive.c
> +++ b/hw/intc/pnv_xive.c
> @@ -1646,6 +1646,12 @@ static uint64_t pnv_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
>      return xive_tctx_tm_read(XIVE_PRESENTER(xive), tctx, offset, size);
>  }
>  
> +static bool pnv_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
> +                                bool is_write, MemTxAttrs attrs)
> +{
> +    return current_cpu != NULL;
> +}
> +
>  const MemoryRegionOps pnv_xive_tm_ops = {
>      .read = pnv_xive_tm_read,
>      .write = pnv_xive_tm_write,
> @@ -1653,6 +1659,7 @@ const MemoryRegionOps pnv_xive_tm_ops = {
>      .valid = {
>          .min_access_size = 1,
>          .max_access_size = 8,
> +        .accepts = pnv_xive_tm_accepts,
>      },
>      .impl = {
>          .min_access_size = 1,
> diff --git a/hw/intc/pnv_xive2.c b/hw/intc/pnv_xive2.c
> index ae424d01c4..62e561850f 100644
> --- a/hw/intc/pnv_xive2.c
> +++ b/hw/intc/pnv_xive2.c
> @@ -2256,6 +2256,12 @@ static uint64_t pnv_xive2_tm_read(void *opaque, hwaddr offset, unsigned size)
>      return xive_tctx_tm_read(xptr, tctx, offset, size);
>  }
>  
> +static bool pnv_xive2_tm_accepts(void *opaque, hwaddr addr, unsigned size,
> +                                 bool is_write, MemTxAttrs attrs)
> +{
> +    return current_cpu != NULL;
> +}
> +
>  static const MemoryRegionOps pnv_xive2_tm_ops = {
>      .read = pnv_xive2_tm_read,
>      .write = pnv_xive2_tm_write,
> @@ -2263,6 +2269,7 @@ static const MemoryRegionOps pnv_xive2_tm_ops = {
>      .valid = {
>          .min_access_size = 1,
>          .max_access_size = 8,
> +        .accepts = pnv_xive2_tm_accepts,
>      },
>      .impl = {
>          .min_access_size = 1,
> -- 
> 2.54.0
> 


Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>

