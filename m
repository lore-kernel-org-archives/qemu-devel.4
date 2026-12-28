Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9BF606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=polDvUFb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBypY65i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiBm1-0004cZ-Uv; Mon, 28 Dec 2026 09:32:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiBll-0004bb-3K
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:32:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiBli-0004TT-RE
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:32:12 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBquar4026633
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 14:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 amXQFFkzCTCX2sd/XblEgkfraW8nJoxpYNZQSvyLNc0=; b=polDvUFbzSl76Edb
 AuGyRVeMfeQs8C3xFKCLeeUx2Vg4wqGroKFpJFkM/hE7d5oMHqBlvsuL2s+01Qsq
 gk7pAtTMuJIjT23XziRZHfwSi2CLtZ+pEKUhHq/YtdI8A+45IK9TmlnvTjx3NcAR
 eu7+ZttdVLiQ5V/8Kdui6ok4/a0iTZjQ3Rxt3b03OKsJo55x5SwE7csQL3HpAOQs
 NO6dNB7eZqtLunSPMGZCdVPSY+bFuq2YwwI0Jf7ZfxidoRtYQIwLkGHU9vDadW5R
 hL2XXHgQNp3nAvanUT2OacvYa8ivVKgN76biftjFyPmykCglim/1C8883zEtkNc/
 B2b8UA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junvern3w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 14:32:07 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9249f94fccfso88140946d6.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 06:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798468327; x=1799073127; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=amXQFFkzCTCX2sd/XblEgkfraW8nJoxpYNZQSvyLNc0=;
 b=MBypY65iKgU8WVQJf4tMYVNb/mPsVQHypkN1qIInGjiPh69UIknJMICLHdiNqxlOle
 QRU1hs8KRc2saqpgN5BUUGPIuEemW7Kb0YlWyAiBcPgZNAodL/4bnt1/QA4+lLCiR9fp
 i0F2A2L1+pxuikFi+MYw7nCCrgvU7dlhqmBdkHuNLwBhCrZvaI+1ZKDEJqubEA+LAHKc
 o661z+ITKj5BXje9z5ZnA5OycTd5CKoLDUwpOCmeA3B4+5SUCT9jnBFiA8mEXzVpbU99
 EJoZEJWKB2njB+NDoMRohccZH2lfVl8xKkSd0g/6/DLLzVwhMVVHNe32VvmE5meorWd3
 LhRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798468327; x=1799073127;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=amXQFFkzCTCX2sd/XblEgkfraW8nJoxpYNZQSvyLNc0=;
 b=TOCpF31OBsLbHassWJ31uRnM4rXAJBegmgky5s0gTwU6rVTKxwoIkMANmzJx2xbFGf
 vLU5L9iAvAY9BPrVjBUry25Sam4aKn0R/FiHfMbsvml+biOawz/6daMogSFPahpg+Ifg
 e1u1w4zzfIvzrduY/Z10zbQI1ZxVNcG/wZ5/WOQauqV0VHAQvstgxX/I1cGlVZd/TRsV
 aCqIhQC6b5E7CkUVvtJagKraIE66+XwuGdA+HstCbJmcc6gyrkCalhbTbrp9o9HQVxxC
 tM3UbuR/6kkftoECgiUo0sylfA9IHnCwZEvmJmaslTUqsjQi5JimCsFP72xRAFSrGjRq
 JtuA==
X-Forwarded-Encrypted: i=1;
 AL+hErGFtnyQ04a2YECzqvbmIpb2NoZ/y512PK0ig7ENHSKvZTiHb2DT+fc8/a22mFlcO+ym1S+OCIGIeZmA@nongnu.org
X-Gm-Message-State: AB4q+uEAARfUC7fem+RrkHKdR7fiX+/ZRMbc6ZbdnnrzME09ySjdPfgo
 43bHvMQanbpXxOiuPEovPl6Lu9JgecT2tYtf8Nb0QnjTJ+a37GbYHueMNgoT1M17OHA/GUwLfsx
 tzhs9mU0mqxgReb2HE1VFNSBPDcXqGd9Av0ihUPyKcPNWUK6BMH0WjEpWBA==
X-Gm-Gg: AZFdTZfYlfEDrnww9rZQlg6T1DpLFLpj8SctjRGaq9WZa3hhZ+7ZKZvhTTq1fq9Vbko
 fxfzl7nubyLyT8Oq3xY5Zmv3YahhKMRKT+1r9/sJQqag6tMXUAOxJJfUluqMD+b0YOMhZblk3fU
 iYHJcPlrPXQeSs8gcErt+0TIb2Vn9ru1HDjaye/k8yfqfY8UCXVeQO+U1SVacWHFy1ZUYtHZ734
 do0lgwc03cMpzRQHT7V0WXHuXXuVS6bQ2ECdeWWFB/7z+d4BjuQo0/RyJ0UaKPBxY/JX7eQVJJ3
 KfTyjt+yHvA9txzTblhsEa52ybx3JqRzzkUKair+mdWcgpU1waU6MzQgwzGiYwW3VJ9YtoSbgmk
 FmX0MRo1YZcnljkfp/ZE5QYA29qC1P9Pck0N45n5jOMxmF0MQv6q33pu3J3osPM/3LODufOn9B/
 1Af9xwCnYrdqmLAKqJf+ej
X-Received: by 2002:a05:6214:5096:b0:924:9b15:8a3d with SMTP id
 6a1803df08f44-9249fe5319amr347339366d6.28.1798468326821; 
 Mon, 28 Dec 2026 06:32:06 -0800 (PST)
X-Received: by 2002:a05:6214:5096:b0:924:9b15:8a3d with SMTP id
 6a1803df08f44-9249fe5319amr347338926d6.28.1798468326226; 
 Mon, 28 Dec 2026 06:32:06 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249faef6c8sm170908116d6.2.2026.12.28.06.32.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 06:32:05 -0800 (PST)
Message-ID: <35316afd-ca11-40eb-8b12-f6ffdc8c3811@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:32:02 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv/tcg: check PMP only for the bytes in the
 current page
To: Mahmoud Abumandour <ma.mandourr@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261225074434.2399369-1-ma.mandourr@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261225074434.2399369-1-ma.mandourr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b3272e7 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=Q0uMEPEp0LLUO7Rv:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xeqrRX6Ii6oBZ4MzunYA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: VX8eMh0o2eRBCAzNcg56U3kmq7-7Cm5y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NiBTYWx0ZWRfX4SzP+oACi1RF
 hStp9PQdFqGPo4BwBpwj8t+VJYFDvSqKCDlvFay0XY4rUH6tLv9Ir9jCqq08t5Zzxtyy2iMwHoY
 hm5Uuox8o3urRaHwcrRwN0cqqMsRFZCK/tUO5iRCQNC5lDd2kRjRdNojpjkB4MILwiBs+JHIwS8
 BRy9TbVWD1pizviy7lNc5PH7HrsUl+1M6DlAUsO6C9qlUN/T6nnXThy7W45ZtsDJ4AjPKefstJV
 /9urcgwM2YNjrPpQN2qXdgYAiC8ZzXEmhnvbV6Iae2DCNyUQiWOiHyCknDBfTpfNBs0GEMyaNQU
 CXGr1PDU9DeUyUTU8xk4Hy3OeWXka4aUPq/ZV0j7p6g5O2UlyLljqfqobDXn2JVBoJgwamJIcNW
 0ZBAyVuCjDdhKlan14h3J7LypBY8lyCujezQb5RIsfshadzKMWr/HqsniIcnTeY+ILeygwoEguj
 FbcjVdRpmRnPMzxYTig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NiBTYWx0ZWRfXxxe6c8JNnetl
 F2zi4g7HjXUe/W5A8Lwjx28+5nNoFmv3yNiAbYcPT8NJuqR6ZyngiFTDDX0Srqe27dd7L4r60wQ
 nKFdGR7snBt223E2/e3yO9vJgyotXQ8=
X-Proofpoint-ORIG-GUID: VX8eMh0o2eRBCAzNcg56U3kmq7-7Cm5y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280056
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/2026 4:44 AM, Mahmoud Abumandour wrote:
> Restrict PMP checks to the current page. Accesses that cross the page
> can require two translations to non-contiguous frames. A check for a
> single contiguous access can cause a spurious access fault
> 
> Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>

Please add a:

Fixes: db21e6f72721 ("RISC-V: Fix a PMP check with the correct access size")

> ---



>   target/riscv/tcg/cpu_helper.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 27e9f2e179..8a3212b02f 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1789,6 +1789,11 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>       /* default TLB page size */
>       hwaddr tlb_size = TARGET_PAGE_SIZE;
>   

No need to add a blank line between 'tlb_size' and the new variables.  It's
all the same (and rather big) declaration block.


With these changes:


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>



> +    int page_offset = address & ~TARGET_PAGE_MASK;
> +    int pmp_left = TARGET_PAGE_SIZE - page_offset;
> +    /* check only within the current page if it crosses page boundary */
> +    int pmp_size = size > pmp_left ? pmp_left : size;
> +
>       env->guest_phys_fault_addr = 0;
>   
>       qemu_log_mask(CPU_LOG_MMU, "%s ad %" VADDR_PRIx " rw %d mmu_idx %d\n",
> @@ -1833,7 +1838,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>               if (ret == TRANSLATE_SUCCESS) {
>                   ret = get_physical_address_pmp(env, &prot_pmp, pa,
> -                                               size, access_type, mode);
> +                                               pmp_size, access_type, mode);
>                   tlb_size = pmp_get_tlb_size(env, pa);
>   
>                   qemu_log_mask(CPU_LOG_MMU,
> @@ -1868,7 +1873,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>           if (ret == TRANSLATE_SUCCESS) {
>               ret = get_physical_address_pmp(env, &prot_pmp, pa,
> -                                           size, access_type, mode);
> +                                           pmp_size, access_type, mode);
>               tlb_size = pmp_get_tlb_size(env, pa);
>   
>               qemu_log_mask(CPU_LOG_MMU,


