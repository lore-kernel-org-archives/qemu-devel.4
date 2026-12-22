Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE35F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nivC19kS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfzqc-0006rR-98; Tue, 22 Dec 2026 08:24:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfzqa-0006r3-Qf; Tue, 22 Dec 2026 08:24:08 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xfzqY-00073e-Uo; Tue, 22 Dec 2026 08:24:08 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMD0HYv586094; Tue, 22 Dec 2026 13:24:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=614lXi
 eVEGe6CWSLVMedCM4Gl6q52OTaXseObUHm4VE=; b=nivC19kSKjYmCkkzSy/Scs
 L8UOFJ84VSTxB2LOjQ6fwr1N6XR1wBtobfxMOQe9leIcIDA5Tb9ImOjiSLbYG9BB
 PR3IRgx/3lvOXnsxvOk8pHNZxUWfX7XqYhhy9FdFj6smiMeOsH5x4smjkMTLyWvm
 LDIhqGqG6refIo5otZ9z9GAOXseNbO+LRzvw+WtXBKasEVaO7AWgfOTnvRDZ+wXR
 LGJg2JBz9xAKXzdQeNNrYjs88TO2YF/NGFkj3/BMOqaf30WFAO8k3cP+PZKhJLUU
 KGryOijmyWicTwBEHG0QVpNn1J1uYq4UNRC1XVvYISRrkdN4iqYzvA28MQpE0UFw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueu7ej-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 13:24:04 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMCZBf33837362; Tue, 22 Dec 2026 13:24:03 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg0pe6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 13:24:03 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BMDO1vD26280648
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Dec 2026 13:24:01 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 27C6D5805D;
 Tue, 22 Dec 2026 13:24:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 79E3F58059;
 Tue, 22 Dec 2026 13:23:58 +0000 (GMT)
Received: from [9.87.138.187] (unknown [9.87.138.187])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 22 Dec 2026 13:23:58 +0000 (GMT)
Message-ID: <ebcf5f29-35dd-4cd4-9796-71263c9e99c2@linux.ibm.com>
Date: Tue, 22 Dec 2026 18:53:56 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/23] target/ppc: Register L1CSR2 on
 e500mc/e5500/e6500 cores
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Bernhard Beschow <shentey@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261108120034.1755008-1-bin.meng@processmission.com>
 <20261108120034.1755008-8-bin.meng@processmission.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261108120034.1755008-8-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX+Ki5nKYtl5c5
 Y4gJ4gTJsfU70FDABQQf5BTOrD6ICrgqnh2d0jEgU4nKQ5/C/I7tIAbAQLZAUdqlHAPSnPiUSiL
 rq++oIBJM+oalhwlAl8jj9ktRS7opnElqeZhBxxqqO5kdE24I9W3e6zNhcBe/PyUIq3D+/NtyDe
 ff6Cof0sRjmUD2DKo3ZXkTLSOK4EvKFBeA73Xn4p7eYaLGuWugibuRzOa6QK1aAMxNCbE1P5kDu
 NBahq8LBYFdbsFM4hbKnDtoMKlBGcBKNHA5cJrh2ZHBtqmy2p+9KMnTGZpnnnhDM7jGPph0k5sU
 bghM3rWX6BPNHyxdYykic9tqfTgsDiS87W3LfNYE0dStK2Dm7gmq5f9qE8OR++gT9YErWNwbR3r
 1OqlgvyfMkdjjyxG2BVH2/tvgK9pd+6Ll+/NoWbj96PGyvd+8RKyTSOvzvNXkQWLjiywqTQfOt6
 2lpHOpf3MvINi2iJMKA==
X-Proofpoint-ORIG-GUID: eJeUuKRVaRePH6xgmMifEHApOKYpl52D
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2a79f4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=8AirrxEcAAAA:8
 a=FRSEYCzRAAAA:8 a=VnNF1IyMAAAA:8 a=4B8woMcauOybBN76kB0A:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX/XMixHjrqH2d
 /LB6lYNOOSZUV/EPKYFjAaZsNqoMNqmZQDJO4P0L/4XpbQp4oBVzef4+rQX2Iyo8unBL5sSLHz0
 1KIM/1ShSQYhg3N3tMNFZhXRog6yFK4=
X-Proofpoint-GUID: OKM92nXuN9E9hl9pS8bqJny7P9VP1cRF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220035
Received-SPF: pass client-ip=148.163.158.5; envelope-from=rathc@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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


On 11/8/26 17:30, Bin Meng wrote:
> U-Boot programs the L1 data cache stash identifier before entering
> its C initialization code. The e500mc, e5500 and e6500 core manuals
> define L1CSR2 as a 32-bit SPR with number 606 (0x25e) and reset
> value zero.
>
> Expose the register on all three cores, excluding e500v1 and e500v2.
>
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
>
> ---
> Reference:
> - E500MCRM (Rev.3), section 2.14.3
>    https://www.nxp.com/docs/en/reference-manual/E500MCRM.pdf
> - E5500RM (Rev.4), section 2.14.3
>    https://www.nxp.com/webapp/Download?colCode=E5500RM
> - E6500RM (Rev.0), section 2.11.3
>    https://www.nxp.com/docs/en/reference-manual/E6500RM.pdf
>
> (no changes since v1)
>
>   target/ppc/cpu.h      | 1 +
>   target/ppc/cpu_init.c | 4 ++++
>   2 files changed, 5 insertions(+)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 0cbc55c470..0dea3a9d2b 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -2040,6 +2040,7 @@ void ppc_compat_add_property(Object *obj, const char *name,
>   #define SPR_BOOKE_DSRR1       (0x23F)
>   #define SPR_BOOKE_SPRG8       (0x25C)
>   #define SPR_BOOKE_SPRG9       (0x25D)
> +#define SPR_Exxx_L1CSR2       (0x25E)
>   #define SPR_BOOKE_MAS0        (0x270)
>   #define SPR_BOOKE_MAS1        (0x271)
>   #define SPR_BOOKE_MAS2        (0x272)
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 7a569970bc..5db9ea8b70 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -2965,6 +2965,10 @@ static void init_proc_e500(CPUPPCState *env, int version)
>                    &spr_read_generic, &spr_write_e500_l1csr1,
>                    0x00000000);
>       if (version != fsl_e500v1 && version != fsl_e500v2) {
> +        spr_register(env, SPR_Exxx_L1CSR2, "L1CSR2",
> +                     SPR_NOACCESS, SPR_NOACCESS,
> +                     &spr_read_generic, &spr_write_generic32,
> +                     0x00000000);
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
>           spr_register(env, SPR_Exxx_L2CSR0, "L2CSR0",
>                        SPR_NOACCESS, SPR_NOACCESS,
>                        &spr_read_generic, &spr_write_e500_l2csr0,

