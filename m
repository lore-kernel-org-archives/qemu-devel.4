Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C26B606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDzLU29F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AmFxPWQ/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgikQ-0007NC-6k; Thu, 24 Dec 2026 08:20:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgikO-0007MG-Ic
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 08:20:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgikM-0002np-Cp
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 08:20:44 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD3rSg538144
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:20:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yh6J4GhfHRN73eOGhSejvlD2NlpERNN0LMp+/IAWfk4=; b=lDzLU29FGn2zeAcb
 GiU20nyH9BmS2QUJcDV/nbhUddQFq2Hi3CD3daRDVtk8XiugnZ6ItUAgw9eBcLXL
 4l4Ne0XyqivOMiUGbWH2GCXF6qkdGBXEpkJPtr99BhsNIrIekyyAFXQlPqr7qnzY
 NuSlX5kij8h7u2nPIDIR+7kISfilI1/m3m2Xw6elYwxroAmUKWrY89d3S0eeg/el
 Ml3J3NH+KGApFSm05kldY9YT7DsJQBMIRgEeDAF4JX2y3lyOAnI/JCzCgMDtMLwP
 pECPzPSJfU3SL+yo0D7ZTPLO7qC1ObnDiW+QjFlWPLCHRlaMOOzPKvupUJ5RVbZ4
 aTQWQw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcuvpr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:20:41 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9264e1e1959so34703336d6.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 05:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798118440; x=1798723240; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yh6J4GhfHRN73eOGhSejvlD2NlpERNN0LMp+/IAWfk4=;
 b=AmFxPWQ/cRfklm7x7HOUvJ1Hei65XOivP8cs+2uhLgaPey2JExo9VpaScHORAIvQpR
 egJC8piG1uHruf3W7hHQMJnuOSQBDCUkg8iKY4qiQqhC3w2XRpmJwsR1ZOdH9OjUQmM8
 jYMn5rBlIq+ALSu8FXsWpq1VPTwS7Y/5qkLxGZyQhm3fjycdsFWJwWUEotB84WFN9EnH
 VEw9anW9eHj7VzyIwq42mI4e2sLdPVnBiXPig5EhnJFmkyZAKm2h8S7cpxZdonXUGwVQ
 txhgFR+lr98h0Wsc+WLTLC1GEi8pAqr29R9yfBWlpfBTANzCwsrFouDAwjbXepqfID/N
 A0gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798118440; x=1798723240;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yh6J4GhfHRN73eOGhSejvlD2NlpERNN0LMp+/IAWfk4=;
 b=kvA/DRLtal8AHvyXkgAmjv8ZCwhs7kGijWCHA/1AgEoprHNHrA4Xw9IiRbhTKfyvVO
 /sa5W8Y6xC1BOTDo7snAqdM5Y4JwvFYTSqhkhC/l6HotMA1b559PoEYjy4RhYIs9IRJ0
 pGzSnHeZHWHbydActFGEW8MW5H5OTJUb4rJGF323LfUc3MiBoTAHOy5P05ajQsc/p7H9
 CGOszFoZH/OYIy+lpM7N4jXcVCf4w+EMV1Nvl3l+5MQZ9+aFehaP/flQhpa1miaCXQ2/
 S6qlF/wOcQ3VzBmseMVMRZHIrX6caRe4aCeMpgMF8sKssAvTre7Khv3BdyLPu65ZyJWJ
 vEnA==
X-Forwarded-Encrypted: i=1;
 AL+hErF5RGQhKFUK4s+QVfZmjgg+JP90tlQ6+m5P7dUpTZ2HrtwOLgzkFDambtNjcaGJLS7kY+FonLezwBtF@nongnu.org
X-Gm-Message-State: AB4q+uE/ItOAwxKjL9Hn0KKz2wSkb54IIHvLkHJWQOAoE67+Tg+d61ZL
 UZ0F+j5Fjqk4gE+pHyGud03wFxhR/nS+tPsWhiR7Nj1MFhT91OnlzVsUZykMUvew3fTwv41QOsZ
 wk98TAF+uYGKT1hAr59iKAYNrZ+dXOxBLsik1pWxVONeA9eE/CbQkGtsWcBt55BeiMQ==
X-Gm-Gg: AZFdTZdL9cd4A8KbtlK1dAC5hkKMle2m3B3vuRVIcDTwTXaa8j2fEgAarp38OCes2Bc
 J9R8W/9yG60Xa5cJL5nX6+D6qLAeDuXqnmXUnf1p4/b0i1mD4ezZ3CSJDm3iWXPTk3sA64C+sCZ
 rLZQrgIR06k9BlCMUPEF5OM2RC0WOgIFcjEmMlVtlMte1GvadldHrq0DcUZziUIR+Pd/AI3r+qc
 sLUSddBYC6Mz3C2jziv8vW48zHDsj9tS7e5kruFbwaJnCr930R9o8rCgSMke+yPAYW5VXnhwqOL
 7Jj//cMepUTXP+c2Tm955gWBl2Nbu0XHx0JkigX4Bh1phy+s+OrOExYibUUZN9dkdpz3FX2EaRo
 HHQDlTBn+zRvKsd1dRoD3QjIZ6kdKIHyVMLD6YeMKQaRfPHXNLx0m/JJBq0lzHvgAyDddsSQMUx
 Lw/9XEANPJneIk9gXE9gWT
X-Received: by 2002:a05:6214:5685:b0:924:8640:9063 with SMTP id
 6a1803df08f44-9249fcc13f6mr152140816d6.41.1798118440494; 
 Thu, 24 Dec 2026 05:20:40 -0800 (PST)
X-Received: by 2002:a05:6214:5685:b0:924:8640:9063 with SMTP id
 6a1803df08f44-9249fcc13f6mr152140516d6.41.1798118440056; 
 Thu, 24 Dec 2026 05:20:40 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92484c67a98sm111219686d6.43.2026.12.24.05.20.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 05:20:39 -0800 (PST)
Message-ID: <0ee99cff-cea2-4cf5-a4cf-f5e8939a583d@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 10:20:36 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] hw/riscv/virt: Enable virtio-mem-pci on RV64
To: Qingwei Hu <qingwei.hu@bytedance.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, david@kernel.org, mst@redhat.com,
 pbonzini@redhat.com
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
 <7af0209193d03376cc4180c65d9cdf4aa9077e86.1798018851.git.qingwei.hu@bytedance.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7af0209193d03376cc4180c65d9cdf4aa9077e86.1798018851.git.qingwei.hu@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX7MMgNh8IQito
 vs/WptdW2vYbPFKp19aYz0XBxAWy7IrBo35Bn5/oagmjwdNUyBmI9fQ8VDoDgWPuHCdty5xTK9t
 sgw57vBcmKHnm8jn/oUncdKY6NJHIf8=
X-Proofpoint-ORIG-GUID: MXe73oOpYHUKmDwwC8zZfo9wk7DALunx
X-Proofpoint-GUID: MXe73oOpYHUKmDwwC8zZfo9wk7DALunx
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d1c29 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=968KyxNXAAAA:8 a=3fS99CV0oLiacxRXTioA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX7baRmuySm25m
 wGpeyzLMNn8WSj8gQPErGZm0qlbnJufA9badeSv49JdiIxhSTg+JvPjQAfR0+cSmZF4yvdBJby6
 oesvV04QOxdW96fxx8zJE0pgjf/ReEKG7NznPChm5srPHlRP4VyNgou5nfGeSmOHCzZnZ6fusBL
 MO4HJ6PKxUfCBS+VJYznIXyl+Vwt0IrAJCs+B29iRD8d4/B8v/hML8AwpHBi3JUmSA15Kvb7weS
 oyzCjDlDIc/jOU3ihzyjIB8IpLNr2tFEzl1b0JhwKHk+/I5w2Wrk1WjWBtBYUtf4HNFtw19PORv
 L7UxcYDKqqvED/MkXyl6DX139gqSjE52bSL04cyl3+8L3rJjybTCvjD/JjOb4hQOVYyChMJO7aS
 DOMsGaVJeK4LxjCOG598pATVYLv8AEorV9B1zSdOzl8cqpxBQWMXwncTtT1KePPE08qHC63m9Ix
 bP2kk918Z83bDgl5PvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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



On 12/23/2026 7:04 AM, Qingwei Hu wrote:
> Enable virtio-mem on the RV64 virt machine using the device memory
> region and virtio-md callbacks already in place for virtio-pmem.

I was expecting changes in the callbacks too.  But seems like the
existing code in the callbacks suffices for virtio-mem.  I am able
to add a virtio-mem and, using an Ubuntu with kernel 7.0+, I can
see the extra mem being added.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>




> 
> Allow two extra 128 MiB sections in the usable region on RV64 so
> guests can add a whole, aligned memory block even when the requested
> size is smaller than one block.
> 
> AI-used-for: code
> Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
> ---
>   hw/riscv/Kconfig       | 1 +
>   hw/virtio/virtio-mem.c | 1 +
>   2 files changed, 2 insertions(+)
> 
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index 74136c45a7..c4ba7a8855 100644
> --- a/hw/riscv/Kconfig
> +++ b/hw/riscv/Kconfig
> @@ -70,6 +70,7 @@ config RISCV_VIRT
>       select SMBIOS
>       select VIRTIO_MMIO
>       select VIRTIO_PMEM_SUPPORTED if RISCV64
> +    select VIRTIO_MEM_SUPPORTED if RISCV64
>       select FW_CFG_DMA
>       select PLATFORM_BUS
>       select ACPI
> diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
> index b8780982ff..4f1ca9f6b1 100644
> --- a/hw/virtio/virtio-mem.c
> +++ b/hw/virtio/virtio-mem.c
> @@ -185,6 +185,7 @@ static uint64_t virtio_mem_usable_extent_size(void)
>       case SYS_EMU_TARGET_I386:
>       case SYS_EMU_TARGET_X86_64:
>       case SYS_EMU_TARGET_S390X:
> +    case SYS_EMU_TARGET_RISCV64:
>           return 2 * 128 * MiB;
>       case SYS_EMU_TARGET_AARCH64:
>       case SYS_EMU_TARGET_ARM:


