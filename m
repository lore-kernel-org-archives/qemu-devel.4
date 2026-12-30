Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240EE606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 07:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=quwVnohh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xioBL-0006Gb-Iu; Wed, 30 Dec 2026 02:33:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xioBI-0006GD-VV; Wed, 30 Dec 2026 02:33:08 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xioBG-0003z9-FP; Wed, 30 Dec 2026 02:33:08 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU70MiR467878; Wed, 30 Dec 2026 07:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=lolkbO
 dKTR0dKdt/19TGirRJu8XVUdRjCg5MxxBSafU=; b=quwVnohhW1W1CpsMGssLMW
 hGhrsT2SnX2rmpJyE6XceSsB8GiyKlrgvaq2/O3NaSlRNA9D1iSN/PvzluUXASVV
 ZU0zV5WbXcuRo8CilbAHeQRxkJwKY9hsHdqQDTm8x2O/YXOUJ0rA6a22BVD6tVbc
 mZQyJaQ1ZANHrqgvd0S4Rclnll+yKNuJYl3Ao5ic/XvfwpsVQOJzOqocRJ+hecrC
 vQenn8aHtWPOaqx1siClkOCJxi2j8miGmqFONZjUgE2fDwNvhd+EMNhqhNmGGJpt
 ukGU7jsZ5pw9Skz1ctTxoHTeK2yAm+YjXdF19cwdp2TBX611QVLXJkcY8c3v586w
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40e4y36-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 30 Dec 2026 07:33:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU6YboU2970528; Wed, 30 Dec 2026 07:33:03 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpquh3qf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Dec 2026 07:33:03 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BU7X1C96554112
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Dec 2026 07:33:01 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6F12C5805F;
 Wed, 30 Dec 2026 07:33:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7A52458054;
 Wed, 30 Dec 2026 07:32:58 +0000 (GMT)
Received: from [9.111.29.56] (unknown [9.111.29.56])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 30 Dec 2026 07:32:58 +0000 (GMT)
Message-ID: <e7f8c002-69f0-48f4-9f3b-a6ee79d2e664@linux.ibm.com>
Date: Wed, 30 Dec 2026 13:02:56 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] spapr: nested: Fix the return codes for
 H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
References: <20261228084548.191523-1-uverma@linux.ibm.com>
 <20261228084548.191523-3-uverma@linux.ibm.com>
Content-Language: en-US
From: Chinmay Rath <rathc@linux.ibm.com>
In-Reply-To: <20261228084548.191523-3-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX3zowG9Ro2q/2
 av6YetZzO7i2gz2vuhtvE/vzKOBK/om36iNGY3pzMkmQoQ1/t9W8PTGtAcoxfDK3onhGVv8gGYP
 VyPj7aYvbrqmyDq29KDqZtPU3p2H3Uw=
X-Proofpoint-ORIG-GUID: mmcYPtE6tA5123UAiwIC--s4z_eeA7ii
X-Proofpoint-GUID: ctNn9OL5oXBlXE904aSRfOVaVtGDTlr6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX74ebiBu+B1Ev
 JUPyPKZydb6VlDa6tvEznEG7cjHIjIgI1b5AhhMmjAn8fK5j35sJI4KEjfaaAcXZ08B7bH/VPHt
 kWbpY7NoKo2drbqjW7d5ZYdLr0Kt6cDEyADOc7DFFGVktTNEFFsxONMfoCp42Ek+GhXLL9Pl/Lt
 5yWuZnrslSmb3j5kSJrrT7JyCa7XIJQEXi6++ytReTJPxolLksnh02cRrC2+elFq23PnOCUAStp
 v6XhLIBI3tF0+6A5Fr4Vedu+/wLgHJOb66tCg8JzmtC8kqPvPAjeBsUH29GmkFT+DrSMvbDi1JT
 mi32xbNW65qCao7/6DGAQBQo869r5yTNz3+ZGBFphOq4oGKkQ8iRk6qyshy6rYu67zM9/i9h44e
 Qko2Fns8aCQUPBqsFW2wop7UZVnRkVT+4nFEwX2uqaHOB9c14HMQG90JzDdrXeSavBB1wd8u+em
 AJGyOqjVrs/ITC9Pb6A==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b34b3b0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=69wJf7TsAAAA:8
 a=VnNF1IyMAAAA:8 a=HLEQhsbV3l83Kw46Ii4A:9 a=QEXdDO2ut3YA:10
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300029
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


On 12/28/26 14:15, Utkarsh Verma wrote:
> Instead of returning H_P3 for any kind of error in
> H_GUEST_{GET,SET}_STATE and H_GUEST_RUN_VCPU hcalls, return proper error
> code.
> Additionally add the missing return code values: H_INVALID_ELEMENT_ID,
> H_INVALID_ELEMENT_SIZE, H_INPUT_BUFFER_NOT_DEFINED, and
> H_INPUT_BUFFER_TOO_SMALL (values taken from Table 180 in PAPR v10.60)
>
> Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
Thanks for addressing the comments from v2. LGTM.
Reviewed-by: Chinmay Rath <rathc@linux.ibm.com>
> ---
>   hw/ppc/spapr_nested.c         | 45 +++++++++++++++++++++++------------
>   include/hw/ppc/spapr.h        |  4 ++++
>   include/hw/ppc/spapr_nested.h |  1 +
>   3 files changed, 35 insertions(+), 15 deletions(-)
>
> diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
> index b1e744eff8..3ce2271ad6 100644
> --- a/hw/ppc/spapr_nested.c
> +++ b/hw/ppc/spapr_nested.c
> @@ -1112,7 +1112,12 @@ static void log_element(struct guest_state_element *element,
>                     be64_to_cpu(*(uint64_t *)element->value));
>   }
>   
> -static bool guest_state_request_check(struct guest_state_request *gsr)
> +static target_ulong gsr_buf_too_small(struct guest_state_request *gsr)
> +{
> +    return gsr->hcall == H_GUEST_RUN_VCPU ? H_INPUT_BUFFER_TOO_SMALL : H_P5;
> +}
> +
> +static target_ulong guest_state_request_check(struct guest_state_request *gsr)
>   {
>       int64_t num_elements, len = gsr->len;
>       struct guest_state_buffer *gsb = gsr->gsb;
> @@ -1122,7 +1127,7 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>   
>       /* gsb->num_elements = 0 == 32 bits long */
>       if (len < (int64_t)sizeof(gsb->num_elements)) {
> -        return false;
> +        return gsr_buf_too_small(gsr);
>       }
>   
>       num_elements = be32_to_cpu(gsb->num_elements);
> @@ -1133,7 +1138,7 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>       while (num_elements) {
>   
>           if (len < (int64_t)offsetof(struct guest_state_element, value)) {
> -            return false;
> +            return gsr_buf_too_small(gsr);
>           }
>           id = be16_to_cpu(element->id);
>           size = be16_to_cpu(element->size);
> @@ -1144,14 +1149,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>           /* buffer size too small */
>           if (len < (int64_t)(offsetof(struct guest_state_element, value) +
>                               size)) {
> -            return false;
> +            return gsr_buf_too_small(gsr);
>           }
>   
>           type = guest_state_element_type_find(id);
>           if (!type) {
>               qemu_log_mask(LOG_GUEST_ERROR, "Element ID %04x unknown\n", id);
>               log_element(element, gsr);
> -            return false;
> +            return H_INVALID_ELEMENT_ID;
>           }
>   
>           if (id == GSB_HV_VCPU_IGNORED_ID) {
> @@ -1162,14 +1167,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>               qemu_log_mask(LOG_GUEST_ERROR, "Size mismatch. Element ID:%04x."
>                             "Size Exp:%i Got:%i\n", id, type->size, size);
>               log_element(element, gsr);
> -            return false;
> +            return H_INVALID_ELEMENT_SIZE;
>           }
>   
>           if ((type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_READ_ONLY) &&
>               (gsr->flags & GUEST_STATE_REQUEST_SET)) {
>               qemu_log_mask(LOG_GUEST_ERROR, "Trying to set a read-only Element "
>                             "ID:%04x.\n", id);
> -            return false;
> +            return H_INVALID_ELEMENT_ID;
>           }
>   
>           if (type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_HOST_WIDE) {
> @@ -1177,14 +1182,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>               if (!(gsr->flags & GUEST_STATE_REQUEST_HOST_WIDE)) {
>                   qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a host wide "
>                                 "Element ID:%04x.\n", id);
> -                return false;
> +                return H_INVALID_ELEMENT_ID;
>               }
>           } else  if (type->flags & GUEST_STATE_ELEMENT_TYPE_FLAG_GUEST_WIDE) {
>               /* guest wide element type */
>               if (!(gsr->flags & GUEST_STATE_REQUEST_GUEST_WIDE)) {
>                   qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a guest wide "
>                                 "Element ID:%04x.\n", id);
> -                return false;
> +                return H_INVALID_ELEMENT_ID;
>               }
>           } else {
>               /* thread wide element type */
> @@ -1192,14 +1197,14 @@ static bool guest_state_request_check(struct guest_state_request *gsr)
>                                 GUEST_STATE_REQUEST_HOST_WIDE)) {
>                   qemu_log_mask(LOG_GUEST_ERROR, "trying to get/set a thread wide"
>                               " Element ID:%04x.\n", id);
> -                return false;
> +                return H_INVALID_ELEMENT_ID;
>               }
>           }
>   next_element:
>           element = guest_state_element_next(element, &len, &num_elements);
>   
>       }
> -    return true;
> +    return H_SUCCESS;
>   }
>   
>   static bool is_gsr_invalid(struct guest_state_request *gsr,
> @@ -1470,11 +1475,13 @@ static target_ulong getset_state(SpaprMachineState *spapr,
>       struct guest_state_element *element;
>       struct guest_state_element_type *type;
>       int64_t lenleft, num_elements;
> +    target_ulong rc;
>   
>       lenleft = gsr->len;
>   
> -    if (!guest_state_request_check(gsr)) {
> -        return H_P3;
> +    rc = guest_state_request_check(gsr);
> +    if (rc != H_SUCCESS) {
> +        return rc;
>       }
>   
>       num_elements = be32_to_cpu(gsr->gsb->num_elements);
> @@ -1526,12 +1533,16 @@ static target_ulong map_and_getset_state(PowerPCCPU *cpu,
>       gsr->gsb = address_space_map(CPU(cpu)->as, gsr->buf, (uint64_t *)&len,
>                                    is_write, MEMTXATTRS_UNSPECIFIED);
>       if (!gsr->gsb) {
> -        rc = H_P3;
> +        if (gsr->hcall == H_GUEST_RUN_VCPU) {
> +            rc = H_INPUT_BUFFER_NOT_DEFINED;
> +        } else {
> +            rc = H_P4;
> +        }
>           goto out1;
>       }
>   
>       if (len != gsr->len) {
> -        rc = H_P3;
> +        rc = gsr_buf_too_small(gsr);
>           goto out1;
>       }
>   
> @@ -1569,11 +1580,13 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
>       }
>   
>       if (set) {
> +        gsr.hcall = H_GUEST_SET_STATE;
>           if (flags & ~H_GUEST_SET_STATE_FLAGS_MASK) {
>               return H_PARAMETER;
>           }
>           gsr.flags |= GUEST_STATE_REQUEST_SET;
>       } else {
> +        gsr.hcall = H_GUEST_GET_STATE;
>           /*
>            * No reserved fields to be set in flags nor both
>            * GUEST/HOST wide bits
> @@ -1744,6 +1757,7 @@ static void exit_process_output_buffer(SpaprMachineState *spapr,
>       gsr.gsb = gsb;
>       gsr.len = VCPU_OUT_BUF_MIN_SZ;
>       gsr.flags = 0; /* get + never guest wide */
> +    gsr.hcall = H_GUEST_RUN_VCPU;
>       getset_state(spapr, guest, vcpuid, &gsr);
>   
>       address_space_unmap(CPU(cpu)->as, gsb, len, true, len);
> @@ -1884,6 +1898,7 @@ static target_ulong h_guest_run_vcpu(PowerPCCPU *cpu,
>       gsr.buf = vcpu->runbufin.addr;
>       gsr.len = vcpu->runbufin.size;
>       gsr.flags = GUEST_STATE_REQUEST_SET; /* Thread wide + writing */
> +    gsr.hcall = H_GUEST_RUN_VCPU;
>       rc = map_and_getset_state(cpu, spapr,  guest, vcpuid, &gsr);
>       if (rc == H_SUCCESS) {
>           nested_papr_run_vcpu(cpu, lpid, vcpu);
> diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
> index 98a9099b8a..f35716311a 100644
> --- a/include/hw/ppc/spapr.h
> +++ b/include/hw/ppc/spapr.h
> @@ -359,7 +359,11 @@ struct SpaprMachineState {
>   #define H_OVERLAP         -68
>   #define H_STATE           -75
>   #define H_IN_USE          -77
> +#define H_INVALID_ELEMENT_ID               -79
> +#define H_INVALID_ELEMENT_SIZE             -80
>   #define H_INVALID_ELEMENT_VALUE            -81
> +#define H_INPUT_BUFFER_NOT_DEFINED         -82
> +#define H_INPUT_BUFFER_TOO_SMALL           -83
>   #define H_UNSUPPORTED_FLAG -256
>   #define H_MULTI_THREADS_ACTIVE -9005
>   
> diff --git a/include/hw/ppc/spapr_nested.h b/include/hw/ppc/spapr_nested.h
> index f7be0d5a95..91edaf5c92 100644
> --- a/include/hw/ppc/spapr_nested.h
> +++ b/include/hw/ppc/spapr_nested.h
> @@ -400,6 +400,7 @@ struct guest_state_request {
>       int64_t buf;
>       int64_t len;
>       uint16_t flags;
> +    uint64_t hcall;
>   };
>   
>   /*

