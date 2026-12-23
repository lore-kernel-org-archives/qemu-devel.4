Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F19F606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLWg4jQB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NScCggke
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgS12-0005am-G3; Wed, 23 Dec 2026 14:28:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgS0y-0005aO-6s
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:28:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgS0w-00028X-LR
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:28:43 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNJLS5k3405146
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:28:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jx49GvHSf3I0Dy2P8qXK9UkscQXGt0f0+MdH9s3BG3Q=; b=SLWg4jQBD28gGghw
 EfRHzlHftbJDfoGBv9ohXR98WyaCZygaWUXzLjjcEEt1D9jSMueWSBJuupNyCBEy
 WayS8xE04dJcgpTM+i2AMW8Zi3d9g7dZqDc5jnCsfLNq4UxZvfIkQdNs+5/h3Pml
 qzen/S1a4lJOUwHSLRvJOiffkgM+cR7ZA3Yeaqz2Jx21epdGfKnV1Zu9aDWT5L/C
 eW1SS2MAUSj3CjGTNCJ8QsDlyfb2YGrVqWN3NWIc8gJUVEKnkZm14Gmb8jz/PWAf
 aKPescd3OIeOoQF6+3gqoIUwiVRPOf7Wnx+lFK78LA+F9DR3lvA5XEBb02jiJXNa
 mjEb/A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamr0ym-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:28:41 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92492ac44faso31721786d6.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 11:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798054121; x=1798658921; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jx49GvHSf3I0Dy2P8qXK9UkscQXGt0f0+MdH9s3BG3Q=;
 b=NScCggke8uF1JMnoOV6SNChZFWLVy0PZcNuuC3QD516zq0HqZiFsZvlgtXTEv20WuX
 Mga0VB6b8JQ6h4M80AG/rrl+wczisNJChTm4IJb5yiTItY5bI+BSmXjgk9ucnWg0DglM
 LPI5A2ROKaygI9r5ysGaKKJyF6suloMVtAGUsQINxQyst6snznmzc5GTIpzqRrcp6mQS
 A+WFImpFbtv/0Qhn1Vey7LrfP1EmHKjLYYMrSWfUvoGFSfoy4QejqLwMLiMPvkKkE2gK
 YpF44JrgOLrrezJSKeFg9Xo3/29q7wRUcHx7myRAtRBH0uhSyCP8PuR4PiIv9nQe7VRF
 QL+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798054121; x=1798658921;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jx49GvHSf3I0Dy2P8qXK9UkscQXGt0f0+MdH9s3BG3Q=;
 b=Jug+SspGZWuQ7dHnjqnKQhTXEDvLkfmxHOA+LnNc1NYC+Yyer3hNVxGVm7EXzhs2SH
 P60xvXELp38H/p680Yx68MGakMErIwCbWaeWx03ELMBz08co3Nzg/7QFGDWX5yKG4s+n
 N7BBxPmfZujH8bnOrp3qYOgOqZ+be9UereTjaNnPc9u6b1+DOOkUAvGoezxy9vJSGE4y
 hyUz09vAnUBZBGOBPUlIqtqiRyz7Z3J+jLy+5z/gxltUl3dmovji5E3+1h5PPTUq5qCq
 RjR0/FAkSKEqoO/FTo6hyt+GnLPfOQLqTXWK8LkXJdaOifOlSVDLMiQs1/l2bOzj0J9k
 WMVg==
X-Forwarded-Encrypted: i=1;
 AL+hErFRGiKj0h7Q1Eq4J8n3Bx7m62xCtfZ1WSZ9flNDySN19ib3b3LnVlO0uqhAsDGA++COWnIFI2PyfjCu@nongnu.org
X-Gm-Message-State: AB4q+uGKee5Ao3/K149agdHBFTqltOddDNw3WX7G55L/6Lc8LdcnHMl7
 sQpbYwQr3KtGQckoB6/cAWFmWMbLVuxL6A+z8u3nMhLBzlCx79AIWmzd7B5HC7xiC5cLSWe9na4
 gGVvx9oqx/zSYV6DLnnXpnJNy31SBFkTrhxMhSfTz4hy9o/9Lh1JcwYW4wcY9XdDfpg==
X-Gm-Gg: AZFdTZdZi+Vuyb4PW2qhLJs/z7AaH2dAuaWz5Bt4rLSasZ+3ksOnEjgF/RPXR0LjHJW
 GNTQHH8fDR+n9hq3dyBxfIip2FPHGmgZRHrwQC0cEJuaND/gdAw+gxXpMBZH1VVj6hOmbIsA7pw
 N5uFCmGwHpFIaHiyENahSfACFZWxsBSA8ES0Mj07e23fYvJ27bNg5YcFRMo9/4evvYC8n5jNbDu
 BAFAy2+i2J6Q7m+FzQL7up7YdiM9tRqRta9IbA0eFSu9N+kHzQZ73uyBwdBLtaHPirhF+o4movh
 0/2XVjGcFa4RGpp7ksudAN4lq53h0LYsczV7WSXjaQxDjA4FhUX0JsGJQdGWnyviMo+SM+XrDF8
 lFEHVEnA/M/aGAd1EthdjME3rm4NdrUZp/dAFlYREF9/cZysfeVd315H/Cje5sqlsytksfcbzSr
 e8ax398BpkHzVhaX1eL25+
X-Received: by 2002:a05:622a:506:b0:535:2283:20a3 with SMTP id
 d75a77b69052e-5608f4c3932mr124543671cf.33.1798054120604; 
 Wed, 23 Dec 2026 11:28:40 -0800 (PST)
X-Received: by 2002:a05:622a:506:b0:535:2283:20a3 with SMTP id
 d75a77b69052e-5608f4c3932mr124543371cf.33.1798054120127; 
 Wed, 23 Dec 2026 11:28:40 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a6824a1sm121533731cf.23.2026.12.23.11.28.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 11:28:39 -0800 (PST)
Message-ID: <dc3722ff-bcf2-4645-933e-bb8483de60be@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:28:37 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 10/13] hw/riscv: Do not assign an ID to the
 platform bus
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
References: <20261222212318.14753-1-philmd@mailo.com>
 <20261222212318.14753-11-philmd@mailo.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261222212318.14753-11-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX31kN4a4x1SJS
 CcjcUMQgqftJwOgozXHVQG6AuOwOatQNOCycVleywkcN+A62bxlthTePT9kqjDRxrDaoVi/M0p/
 l7jqptKhs+4R+cwG0xHev3QBlFBVysE=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2c20e9 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=cDC5bqygl1VNI7G4:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=69wJf7TsAAAA:8 a=ZiMIAIO6AAAA:8 a=w-UitOExn2Iyh-eftLgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=KohFQSMcaiS2QNUyYz07:22
X-Proofpoint-GUID: m2-yfzl5tIz5BKlReN0LyI9_s2R1ZYMl
X-Proofpoint-ORIG-GUID: m2-yfzl5tIz5BKlReN0LyI9_s2R1ZYMl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX2oRVfAMDXKCA
 vE5SuTPVx7e7kYLGyXouSlEJ8yqiaCYo2N77MwPaK/TxUfbP97oH+K6sZC9F95wgxDyI/eeUa9Z
 pVVlV7IPVtHiOfE2DkJAgpbX0HaFPwjz0QlFPH/Vz0tF9BsckevO6g/TuYNtuBNnUxNpjdDi7e9
 7X/i5ZIy+yOfCKf45k83ASs9bk73Jbo92FEvmelC5T7OlBpnXWmXO1jkfBHM7aByxlKKbIFvli4
 tEINqRCzTl0IZ6hdTdf4vtmNrnF55MMhueda5MNzTF7BuiIrcjAMXqdEgP6sJ3/DEhxOCNJc2WQ
 j7x78DUjb4SJc0g8RWfRlDGeUhnnC1vkzxGB5uMmMuIo/sIkWrx4/A/u++aKOH25SJ+xwv1dN0x
 LU6wCfp6sGBMWmUR/Zw6MbOas0KCowx4AV7eJ8sY+3vVUF4N72grvdKmBCqI86B51FTnZMqIAxl
 gknOCUzGiZzWXgBgIhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230075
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/2026 6:23 PM, Philippe Mathieu-Daudé wrote:
> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> DeviceState::id belongs to the user, so a device with
> id=platform-bus-device duplicates it. Name the platform
> bus with a QOM child property of the machine instead.
> 
> Its QOM path changes from /machine/unattached/device[N]
> to /machine/platform-bus-device.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 1832b7cb3f64 ("hw/riscv: virt: Create a platform bus")
> Reported-by: Markus Armbruster <armbru@pond.sub.org>
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/device-common.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/riscv/device-common.c b/hw/riscv/device-common.c
> index d1a6814f87fa..e12fd6e843e3 100644
> --- a/hw/riscv/device-common.c
> +++ b/hw/riscv/device-common.c
> @@ -33,7 +33,8 @@ DeviceState *riscv_create_platform_bus(DeviceState *irqchip,
>       SysBusDevice *sysbus;
>   
>       dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
> -    dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> +    object_property_add_child(qdev_get_machine(), TYPE_PLATFORM_BUS_DEVICE,
> +                              OBJECT(dev));
>       qdev_prop_set_uint32(dev, "num_irqs", platform_bus_num_irqs);
>       qdev_prop_set_uint32(dev, "mmio_size", platform_bus_mem->size);
>       sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);


