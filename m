Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14232606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FQZnOgpX;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C0umDM6B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgQdr-0008G8-8y; Wed, 23 Dec 2026 13:00:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgQdf-0008EN-T4
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:00:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgQda-0007s7-To
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 13:00:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798048829;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BQEuBqqE7aRx55MRynkyrrwq4iI8BVsPcb7gmYMqaqI=;
 b=FQZnOgpXq3fLHDqZehUKi5dknolKMZdoSJka2Xf6bJtdmcPbNBpLexDh8QnagUpyM3HhgR
 uQxw7JrH7h7xtGtetaWfYT7VD4BcuE/pEoogQwXxI4JiMQ2PCsGsXj4SawYKDPK2UnTBQS
 9nWynqVbGlGHthwzygSkHRh72LWihg0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-336-s6NJ6p6fMTmQcBGxZ5zNmw-1; Wed, 23 Dec 2026 18:00:26 +0000
X-MC-Unique: s6NJ6p6fMTmQcBGxZ5zNmw-1
X-Mimecast-MFC-AGG-ID: s6NJ6p6fMTmQcBGxZ5zNmw_1798048825
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4efa6a4bd2dso1175873f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 10:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798048825; x=1798653625; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BQEuBqqE7aRx55MRynkyrrwq4iI8BVsPcb7gmYMqaqI=;
 b=C0umDM6BbstLB/J1v6jGlehUWktK/oroZwyTBMf/FNTAL1rAwctz1wHb2qrI6pHu55
 4+wK6g2C+bJzS77kA4/gW/NmNEll124mkha/3FnQTd5gIwX4UGcFd0tYV8JVY6LwwxMK
 lkqZ0IluyfSgVvDHOy9qkQVIvDSYc1Pu8qm8mXyYS1/AWNRCKvspcUxBlf3U+J5BFyAH
 8MAaVwWuqJDmRzChNDUjToN7B6GfcCHd+Vdvk1gnWxxl6yBq6HIWaBGEMvzAlnVaVN5v
 3Q4zN2UWIOYXQ1adLPfyO3RTPmnetoq4HJLzOfkEPCcAOAeLaqLjip5l9KnF5IoQPwaX
 Nreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048825; x=1798653625;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BQEuBqqE7aRx55MRynkyrrwq4iI8BVsPcb7gmYMqaqI=;
 b=QdkeBNIgGqkbTk1Af2BkquP+MNZo2PlXCBduT2eke1sp/xUmoxL2O/KMnyASmZTlLF
 OGCPfVrSbjiq+6Jy+1XWg1cyqecOHq7Fjz3SOT1CnyWjYx1qzH22UwChpIaXUHBsm8AE
 YlSK7Kq83kWovksRLTPGEOvvDxbwMX2VL2DJeasp7xpZmOcOZBIacYfE40lDRPAuIid+
 fOmyENpfFIcQ0nDMaRQDQYelvBhUtCrE3OJtPKJrDxyEFiJkuCq7OWyEuUhrgjO6FrPy
 9ZDnnR+V2aVwzIE9EudtZHQzTuAXv4SwfO+VpbNMonU4KQMzhJPcZjMuYDach7oFYdGb
 qNxg==
X-Gm-Message-State: AB4q+uEOWLfjcg44GZLdwYTp10MXllDW2bOyzii0nBnnjY9a+ZpU/0bd
 ZERHRtYGUFQmQGj4N/EKDlqeohXquSw/kwICnXXtfBCbuOO00JgRQ+6ZFKVoEdMCYTS2w1EcUq9
 5CfBI20kDFEgBwk3isnA16l+crDn4c/ePiGRK29XTrWd4EWhelvQHw+8y
X-Gm-Gg: AZFdTZeVcbUejqJBfwvetUdH4cjBcpigrJJ0ImN1ZKl6MKiqD+VGt6zT41MauMzR4/M
 zoDW52Odk7Fhntru255l0qzKBsN376FcZ5NN8+wSH0T9NZK9FR25vMxA1/L6b/CHe1KqcvSZ57D
 92OWCYJiJQijmVlZagSEjsseAz12KCfr40UPVPkO300xAwf370ez1W/ySAQfiBZ1jFlp2jNTw8D
 iCqnfLzcLVTK2ePFZd7XpUZnzIBtHxbG5sCpgYH39guw/nUpmZle9sJwi5yt6RiOAYBDoAtLc5K
 LCR/nWnOqPhl1LeeYisFT0guBDUDNAU8BbXcHlM2IHFbcSgNHvnnO6+zwSha9jp5nsgEinrOHj0
 OGsfyjUn0xwIMvSyU0VMWnjV5HJn4El2RybH+DjTiDRQoT+c66Y+gea5d8t3zQb3bj+SxFpVrAu
 ib3I0JZS3lYhR0agY0DjVFAInH7Q==
X-Received: by 2002:a05:6000:2011:b0:4f1:3edd:f05d with SMTP id
 ffacd0b85a97d-4f13eddf26amr6295321f8f.14.1798048825319; 
 Wed, 23 Dec 2026 10:00:25 -0800 (PST)
X-Received: by 2002:a05:6000:2011:b0:4f1:3edd:f05d with SMTP id
 ffacd0b85a97d-4f13eddf26amr6295276f8f.14.1798048824744; 
 Wed, 23 Dec 2026 10:00:24 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f4612fsm33273151f8f.9.2026.12.23.10.00.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 10:00:24 -0800 (PST)
Message-ID: <979f83d0-ef5a-4a9e-821f-e5442bd80cb6@redhat.com>
Date: Wed, 23 Dec 2026 19:00:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 17/28] hw/arm/smmuv3: Scope IOTLB invalidation and VMID
 tagging by SEC_SID
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215101144.3426892-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215101144.3426892-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 12/15/26 11:11 AM, Tao Tang wrote:
> IOTLB invalidation must select the security state represented in the
> cache key. Add SEC_SID matching to the invalidation helpers and propagate
> the command queue or command-selected state through TLBI handling.
> 
> Select stage-2 capability from the issuing command queue when deciding
> whether to match VMID, including SEL2 for the Secure command queue.
> Use the same stage-2 capability check as NH TLBI when tagging the
> entry. With SEL2 clear, Secure stage-1 entries use the internal
> no-VMID value -1. Non-secure VMID handling is unchanged.
well not exactly there are change in TLBI_NH_ALL that would deserve some clarification> 
> Preserve full-cache invalidation for operations that require it and
> include SEC_SID in the affected invalidation traces.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  include/hw/arm/smmu-common.h |  1 +
>  include/hw/arm/smmuv3.h      |  6 ++++--
>  hw/arm/smmu-common.c         | 18 ++++++++++++++++
>  hw/arm/smmuv3.c              | 41 +++++++++++++++++++++---------------
>  hw/arm/trace-events          |  3 ++-
>  5 files changed, 49 insertions(+), 20 deletions(-)
> 
> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
> index 6d468a8dc99..92bab819653 100644
> --- a/include/hw/arm/smmu-common.h
> +++ b/include/hw/arm/smmu-common.h
> @@ -267,6 +267,7 @@ SMMUIOTLBKey smmu_get_iotlb_key(int asid, int vmid, uint64_t iova,
>                                  uint8_t tg, uint8_t level, SMMUSecSID sec_sid);
>  SMMUConfigKey smmu_get_config_key(SMMUDevice *sdev, SMMUSecSID sec_sid);
>  void smmu_iotlb_inv_all(SMMUState *s);
> +void smmu_iotlb_inv_by_sec_sid(SMMUState *s, SMMUSecSID sec_sid);
>  void smmu_iotlb_inv_asid_vmid(SMMUState *s, int asid, int vmid,
>                                SMMUSecSID sec_sid);
>  void smmu_iotlb_inv_vmid(SMMUState *s, int vmid, SMMUSecSID sec_sid);
> diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
> index 8cd2edc3412..07690e97c9f 100644
> --- a/include/hw/arm/smmuv3.h
> +++ b/include/hw/arm/smmuv3.h
> @@ -110,8 +110,10 @@ OBJECT_DECLARE_TYPE(SMMUv3State, SMMUv3Class, ARM_SMMUV3)
>  
>  #define STAGE1_SUPPORTED(s) \
>      FIELD_EX32((s)->bank[SMMU_SEC_SID_NS].idr[0], IDR0, S1P)
> -#define STAGE2_SUPPORTED(s) \
> -    FIELD_EX32((s)->bank[SMMU_SEC_SID_NS].idr[0], IDR0, S2P)
> +#define STAGE2_SUPPORTED(s, sec_sid) \
> +    (smmu_sec_sid_is_secure(sec_sid) ? \
> +     FIELD_EX32((s)->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SEL2) : \
> +     FIELD_EX32((s)->bank[SMMU_SEC_SID_NS].idr[0], IDR0, S2P))
>  
>  static inline SMMUv3RegBank *smmuv3_bank(SMMUv3State *s, SMMUSecSID sec_sid)
>  {
> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
> index 6148e1555c3..beff5d6288b 100644
> --- a/hw/arm/smmu-common.c
> +++ b/hw/arm/smmu-common.c
> @@ -222,12 +222,30 @@ void smmu_iotlb_insert(SMMUState *bs, SMMUTransCfg *cfg, SMMUTLBEntry *new,
>      g_hash_table_insert(bs->iotlb, key, new);
>  }
>  
> +static gboolean smmu_hash_remove_by_sec_sid(gpointer key, gpointer value,
> +                                            gpointer user_data)
> +{
> +    SMMUIOTLBKey *iotlb_key = (SMMUIOTLBKey *)key;
> +    SMMUSecSID *sec_sid = (SMMUSecSID *)user_data;
> +
> +    return SMMU_IOTLB_SEC_SID(*iotlb_key) == *sec_sid;
> +}
> +
>  void smmu_iotlb_inv_all(SMMUState *s)
>  {
>      trace_smmu_iotlb_inv_all();
>      g_hash_table_remove_all(s->iotlb);
>  }
>  
> +void smmu_iotlb_inv_by_sec_sid(SMMUState *s, SMMUSecSID sec_sid)
> +{
> +    g_assert(sec_sid < SMMU_SEC_SID_NUM);
> +
> +    trace_smmu_iotlb_inv_by_sec_sid(sec_sid);
> +    g_hash_table_foreach_remove(s->iotlb, smmu_hash_remove_by_sec_sid,
> +                                &sec_sid);
> +}
> +
>  static gboolean smmu_hash_remove_by_asid_vmid(gpointer key, gpointer value,
>                                                gpointer user_data)
>  {
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index aae83660b2f..56701545437 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -631,7 +631,7 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>          qemu_log_mask(LOG_GUEST_ERROR, "SMMUv3 S1 used but not supported.\n");
>          goto bad_ste;
>      }
> -    if (!STAGE2_SUPPORTED(s) && STE_CFG_S2_ENABLED(config)) {
> +    if (!STAGE2_SUPPORTED(s, SMMU_SEC_SID_NS) && STE_CFG_S2_ENABLED(config)) {
why do you use SMMU_SEC_SID_NS here and not sec_sid? Isn't it a valid check too when sec_sid is secure?>          qemu_log_mask(LOG_GUEST_ERROR, "SMMUv3 S2 used but not supported.\n");
>          goto bad_ste;
>      }
> @@ -643,11 +643,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>          goto bad_ste;
>      }
>  
> -    if (STAGE2_SUPPORTED(s)) {
> -        /* VMID is considered even if s2 is disabled. */
> +    if (STAGE2_SUPPORTED(s, sec_sid)) {
> +        /* VMID is considered even if stage 2 is disabled in the STE. */
>          cfg->s2cfg.vmid = STE_S2VMID(ste);
>      } else {
> -        /* Default to -1 */
> +        /* No VMID tagging without stage 2 in this Security state. */
do we really need that change?>          cfg->s2cfg.vmid = -1;
>      }
>  
> @@ -1339,7 +1339,7 @@ static void smmuv3_inv_notifiers_all(SMMUState *s, SMMUSecSID sec_sid)
>  }
>  
>  static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
> -                               SMMUSecSID sec_sid)
> +                               SMMUSecSID sec_sid, bool use_vmid)
I would prefer we keep using STAGE2_SUPPORTED internally. >  {
>      dma_addr_t end, addr = CMD_ADDR(cmd);
>      uint8_t type = CMD_TYPE(cmd);
> @@ -1352,10 +1352,8 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>      uint64_t num_pages;
>      uint8_t granule;
>      int asid = -1;
> -    SMMUv3State *smmuv3 = ARM_SMMUV3(s);
>  
> -    /* Only consider VMID if stage-2 is supported. */
> -    if (STAGE2_SUPPORTED(smmuv3)) {
> +    if (use_vmid) {
>          vmid = CMD_VMID(cmd);
>      }
>  
> @@ -1411,6 +1409,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>      SMMUCommandType type = 0;
>      MemTxAttrs attrs = smmu_get_txattrs(sec_sid);
>      AddressSpace *as = smmu_get_address_space(bs, sec_sid);
> +    bool queue_stage2_supported = STAGE2_SUPPORTED(s, sec_sid);
>  
>      if (!smmuv3_cmdq_enabled(s, sec_sid)) {
>          return 0;
> @@ -1553,7 +1552,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>               * VMID is only matched when stage 2 is supported, otherwise set it
>               * to -1 as the value used for stage-1 only VMIDs.
>               */
> -            if (STAGE2_SUPPORTED(s)) {
> +            if (queue_stage2_supported) {
I would prefer we keep using STAGE2_SUPPORTED() directly. Sounds clearer than queue_stage2_supported.>                  vmid = CMD_VMID(&cmd);
>              }
>  
> @@ -1579,18 +1578,25 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>               * If stage-2 is supported, invalidate for this VMID only, otherwise
>               * invalidate the whole thing.
>               */
> -            if (STAGE2_SUPPORTED(s)) {
> +            if (queue_stage2_supported) {
>                  vmid = CMD_VMID(&cmd);
>                  trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
>                  smmu_iotlb_inv_vmid_s1(bs, vmid, sec_sid);
>                  break;
>              }
> -            QEMU_FALLTHROUGH;
> +            trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
> +            smmuv3_inv_notifiers_all(bs, sec_sid);
> +            smmu_iotlb_inv_by_sec_sid(bs, sec_sid);
> +            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +                cmd_error = SMMU_CERROR_ILL;
Can you give more explanation about that change?> +                break;
> +            }
> +            break;
>          }
>          case SMMU_CMD_TLBI_NSNH_ALL:
> -            trace_smmuv3_cmdq_tlbi_nsnh();
> +            trace_smmuv3_cmdq_tlbi_nsnh(sec_sid, SMMU_SEC_SID_NS);
I guess this time we cannot use sec_sid because the command can be issued from the secure queue. Is that a correct understanding. In the positive please add a comment. I would like to make sure we have no place where we forget moving a legacy SMMU_SEC_SID_NS (not converted yet) into the final sec_sid usage.>              smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
> -            smmu_iotlb_inv_all(bs);
> +            smmu_iotlb_inv_by_sec_sid(bs, SMMU_SEC_SID_NS);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
> @@ -1602,7 +1608,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, SMMU_SEC_SID_NS);
> +            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, sec_sid,
> +                               queue_stage2_supported);
so that changed would not be needed>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
> @@ -1612,7 +1619,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>          {
>              int vmid = CMD_VMID(&cmd);
>  
> -            if (!STAGE2_SUPPORTED(s)) {
> +            if (!STAGE2_SUPPORTED(s, SMMU_SEC_SID_NS)) {
I am lost, why do you use  SMMU_SEC_SID_NS here and below?

spec says: "This command opcode is RESERVED and causes CERROR_ILL when Secure stage 2 is not supported."
I guess we are intersted in secure stage 2 here, no?

By the way the spec also says: "This command causes CERROR_ILL when used on the Non-secure Command queue."
Do we have this check anywhere? Secure commands shall not be sent to unsecure queue.

"
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1623,7 +1630,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              break;
>          }
>          case SMMU_CMD_TLBI_S2_IPA:
> -            if (!STAGE2_SUPPORTED(s)) {
> +            if (!STAGE2_SUPPORTED(s, SMMU_SEC_SID_NS)) {
same question here. Can you explain?>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1631,7 +1638,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>               * As currently only either s1 or s2 are supported
>               * we can reuse same function for s2.
>               */
> -            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_2, SMMU_SEC_SID_NS);
> +            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_2, SMMU_SEC_SID_NS, true);
change not needed either.>              break;
>          case SMMU_CMD_ATC_INV:
>          {
> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
> index 8bf81284010..f450ba0dd6c 100644
> --- a/hw/arm/trace-events
> +++ b/hw/arm/trace-events
> @@ -19,6 +19,7 @@ smmu_ptw_page_pte(int stage, int level,  uint64_t iova, uint64_t baseaddr, uint6
>  smmu_ptw_block_pte(int stage, int level, uint64_t baseaddr, uint64_t pteaddr, uint64_t pte, uint64_t iova, uint64_t gpa, int bsize_mb) "stage=%d level=%d base@=0x%"PRIx64" pte@=0x%"PRIx64" pte=0x%"PRIx64" iova=0x%"PRIx64" block address = 0x%"PRIx64" block size = %d MiB"
>  smmu_get_pte(uint64_t baseaddr, int index, uint64_t pteaddr, uint64_t pte) "baseaddr=0x%"PRIx64" index=0x%x, pteaddr=0x%"PRIx64", pte=0x%"PRIx64
>  smmu_iotlb_inv_all(void) "IOTLB invalidate all"
> +smmu_iotlb_inv_by_sec_sid(int sec_sid) "IOTLB invalidate sec_sid=%d"
>  smmu_iotlb_inv_asid_vmid(int sec_sid, int asid, int vmid) "IOTLB invalidate sec_sid=%d asid=%d vmid=%d"
>  smmu_iotlb_inv_vmid(int sec_sid, int vmid) "IOTLB invalidate sec_sid=%d vmid=%d"
>  smmu_iotlb_inv_vmid_s1(int sec_sid, int vmid) "IOTLB invalidate S1 sec_sid=%d vmid=%d"
> @@ -59,7 +60,7 @@ smmuv3_config_cache_hit(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t p
>  smmuv3_config_cache_miss(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t perc) "Config cache MISS for sid=0x%x (hits=%d, misses=%d, hit rate=%d)"
>  smmuv3_range_inval(int sec_sid, int vmid, int asid, uint64_t addr, uint8_t tg, uint64_t num_pages, uint8_t ttl, bool leaf, int stage) "sec_sid=%d vmid=%d asid=%d addr=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" ttl=%d leaf=%d stage=%d"
>  smmuv3_cmdq_tlbi_nh(int sec_sid, int vmid) "sec_sid=%d vmid=%d"
> -smmuv3_cmdq_tlbi_nsnh(void) ""
> +smmuv3_cmdq_tlbi_nsnh(int sec_sid, int target_sec_sid) "cmdq_sec_sid=%d target_sec_sid=%d"
>  smmuv3_cmdq_tlbi_nh_asid(int sec_sid, int asid) "sec_sid=%d asid=%d"
>  smmuv3_cmdq_tlbi_s12_vmid(int vmid) "vmid=%d"
>  smmuv3_notify_flag_add(const char *iommu) "ADD SMMUNotifier node for iommu mr=%s"

Thanks

Eric


