Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845A9606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia7sl22R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OOCbjeUp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xix3j-0001TC-Fb; Wed, 30 Dec 2026 12:01:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix26-0001FA-P0
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:00:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix24-0000KB-Ka
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 12:00:14 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGqggP2832568
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3LG9AzJEb4SgYebQNv8EEF+9Yh48uJsS5yoT6zTMnsY=; b=Ia7sl22Rpn2NS87t
 1zJ8nTaC7YmpZFzxddLZ/vCRYb0VA65+Dyq5a3n0o4gytN3Mm3jSGDJKS/AGeXTM
 iRiJrWPir6ruxH57VeKUt08NgBkG+yAWxdqUmpAvhiMaktdNEFpB7IIVdTZIFS1U
 J0pyrQjKJJR34669VuzNdSGR9Mnf7Vmh82CxrTO/VWjpKo6AMF03eRJZa1OkzlyP
 z1RA7bpZDA8SPo97aYFYOnaN51HKYeHgZwbB3zBzDebED3TNdn7llPQKl7QRKhBP
 5IMdPtqBnY+dojQzljWspD/n7hWSubGFGEUBQtA7UbQv3/UihE7k/QntsbIEsaPk
 OTOIxQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42b3c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 17:00:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-56081472473so75571941cf.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 09:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798650008; x=1799254808; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3LG9AzJEb4SgYebQNv8EEF+9Yh48uJsS5yoT6zTMnsY=;
 b=OOCbjeUpBjjtET4WggDDE4Yg/NKRoaBFpVCAq0oBT+uHnUeKt0BQc+r7mNxtDHhdFb
 5ARhbMThDuGU1Qj5TOwCSwzpp2w1xUK9bfU1zho/WNOZ1IqWC1Ctq3LtAh1JOg5yHtUu
 ug7UyWIPoexnzRKnfrFATcyNylLAz3OtIRrxC2YaFPXNs/gykOBEkvz6VBdtuSzRc3AH
 2JJqRTL5IQ/kFFmNFNja4HXap9Caf9xrq+vVBAcnIHdA2PB8YKoz785EDxlR6u/X+SOk
 HpE+tshoCZ/3fB/fCcIRApMv1Gvs2xo4RPvfiySwmk/Tm9jE8yVrw4zpZMDU2Utr/M1O
 UG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650008; x=1799254808;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3LG9AzJEb4SgYebQNv8EEF+9Yh48uJsS5yoT6zTMnsY=;
 b=1BuiS5YmpmRg1AiavKUoLLwtiT0PhEGgyOSYRyneYijZYyB8sJqj2WwyI7DzrlceqZ
 4G/nDkmT93AWGANnpbDmU83M3DMddFItE/wCx04ifbSFq/zYA02joik6BMSBlqe53eAD
 ZtVMV744p8Iwvrr7cAAUseOh19jJCGRO/m5cmCQ5FEuEHrXfkKVC0JvRRKUn5XVlIqDw
 htJA5l8fjb97LGJpEnXHlfhfNrAu9wlPSx5bfBpcm4Vi12wr+QHLQL0vmn+rZU7KJZqI
 KANN4aca8gtwvo3+0Ixt6sg2gijFh6eVrZjcj1rFjiB+mbwT9bGfgeRrQ1oxLfvydnen
 8hWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGpFQdEjkN7GxET9vtrX+1fU7s60b7KjpTq/ay6KfYpAyB2ak8+6DF+h5k697LklSJAzCI4OZyenPJu@nongnu.org
X-Gm-Message-State: AB4q+uFVqDtthl3XQN41Zg61a8wYPCbWbPM+B+t/4cWaoevSH7ShMp31
 +P3OzlZ0I7875wh8tQYHgrIvMBa0LRQRoO47/7UpxcqTwrTYLUM+G+1DbcWuS5Wv7/zUO+XVIAu
 5ODZDj78Z4SMb9diMe1NxJXUx2jUMq9NEbwFkGjWpkPRTEeEVtOED5BhNVA==
X-Gm-Gg: AZFdTZd4ovd7JyfcCltkr4Bj1ygD1/JepeKLYl7viEwzEosDSUmwfReU5fsbgeF9BA9
 Vp3OabYS+hnjbdfubMOiZno8Q/C5srHhObi/sYoCmBQ87+aZ66muiXUBONo4hvmRIUgiT2eFS6g
 qBuq+S5/slLoSkX9VZZlz8+85kadxvhFuDAhQGU9e+UcgGIVX6ypIPn4dfU11it0eSCBTDoFYd0
 drPcQLV7t7wzKuj2qet6t8NIcKPTB6s0AuQYjMKaDXaHDBnWAyn0ePsH4uw+VnUrfHASZPBLqBb
 6pWcgwj1/2sMIhZ/stxH0DMB9Mb1BkQqSDszS8WFfMeWNRoBUJuiOfyAF21NOu2vc21AkdS3anI
 SxDB/GAxSM0jH/9X6f8d6zu9d7gPkkKP8vRcwpe4cME8r+kBAjfmmTNXIZY0JOPNh8A+qIpBbbd
 yhIdn9FmAC2RP7EtUdqqnf
X-Received: by 2002:ac8:5dcf:0:b0:562:4b73:de36 with SMTP id
 d75a77b69052e-5624b73dfc2mr90061431cf.43.1798650008396; 
 Wed, 30 Dec 2026 09:00:08 -0800 (PST)
X-Received: by 2002:ac8:5dcf:0:b0:562:4b73:de36 with SMTP id
 d75a77b69052e-5624b73dfc2mr90060701cf.43.1798650007768; 
 Wed, 30 Dec 2026 09:00:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-56092fcebf6sm197156311cf.11.2026.12.30.09.00.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:00:07 -0800 (PST)
Message-ID: <c7828874-8f32-4f5f-a1fd-f96c5464550d@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:00:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv64: test Zcmp push and pop in U-mode
 with UXL = 32
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <68a123b7-ee65-4651-9abb-6e7ec88b08ea@oss.qualcomm.com>
 <179864750622.2823261.6061266329501088981@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179864750622.2823261.6061266329501088981@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXxaogjbFKXViU
 RkMnHcrT1VRwOgiO1c4E7PE2WKWw85CUNChj+sxZBNDNAXQDabJzfzVPkp7EWqUqM8htukVjJLW
 jKDLBxhaaoli+Y+49Lev1rtJJ06AO3Vioz7Vgj/q/AheUlrP/RjSAsTguEp6fY6Jqe9od2gM15E
 T38k8JlXLvwqwkHKyWhMYLd+rzf8knutwiAazByA51jQrGQED2odpVpVeziXoxzyvNO33rQzHvU
 fk8GsoSCl5+kjg0lf/sHhZdssawlujjFObGXKT46R+yLEm9j6HiMzzFsL5pwRSn8dccOuM3ljbB
 /f/udPA3/y7wh7GBkyFckYngSICcwNRuJcHLy1Pgc/CCeyAp2Y4OlPst3T+8oh/eyK6RLhcspF7
 hMOHz0mTUXk73WvSVf101cOa3XTGCwrY/7MqMZlcDainTKe6cQ2gPH0toc2OGWgcfkK6mkhbE19
 h+/MsB+4cniiTE8nqcg==
X-Proofpoint-ORIG-GUID: Q4S1ahJovH6F14XCnwv8KAo9-k7K5lt4
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b353899 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=FuGsT99wPWljzW37MAUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2f/tOgg4MoMT
 KlT3DBiXLylcfqPK/W8kT/0Eqb+PleZeCA7OCKCLmWYG6m7AUPUheGQ1rrRTb5UBkgrnH4p5XuI
 R599ZQSJzjSYAWoKwxh0dEJUdIAy8/E=
X-Proofpoint-GUID: Q4S1ahJovH6F14XCnwv8KAo9-k7K5lt4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 1:18 PM, BilalAli10x wrote:
> Hi Daniel,
> 
> Daniel Henrique Barboza wrote:
>> The new test is failing when running with "check" and "check-tcg":
>>
>> 376/494 tcg+tcg-riscv64-softmmu - qemu:riscv64-softmmu-test-zcmp-uxl32     FAIL  0.13s   exit status 1
> [...]
>> I.e. 'mcause' is not '8' during one of the traps.
> 
> Thanks for running it. The test needs Rishab Pradeep's "target/riscv:
> apply pointer masking to Zcmp push/pop", which the cover letter has as
> Based-on, and fails like this without it.

Oh, my bad.  I failed to notice the "Based-on" tag in the end.  I'll apply that
patch and try again.

Thanks,
Daniel

> 
> With UXL = 32, the sp written by cm.push is sign-extended to 64 bits.
> Without Rishab's patch, cm.pop uses it as the address as is, and gets a
> load access fault (mcause 5, mtval 0xffffffff8020010c here). That is
> the trap right after cm.pop in your log.
> 
> Here, with this series:
> - master: aborts with "temp_load: code should not be reached"
> - this series alone: the test fails as above
> - this series plus Rishab's v2: the test passes
> 
> If it is easier, I can send a v2 with only patch 1, and send the test
> on its own once Rishab's series is merged.
> 
> Thanks,
> Bilal


