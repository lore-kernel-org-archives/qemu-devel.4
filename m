Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E45606A338
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G/Ui3czH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o1FZwSBn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPJh-0005eQ-1Y; Wed, 23 Dec 2026 11:35:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgPJI-0005dL-8M
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:35:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgPJE-0006cm-Sf
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:35:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798043723;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vjnlJhemCcrQOGCSM3J3N7cFbWkRU+/9Mjz7V+heKhs=;
 b=G/Ui3czHvvSbPk4aV0uAuQH7OCHQeOXjQi0gEQ7H4kHbPPLbJ+nmT9k8JeiG2n0zYO9+1m
 ShpRRFq/nMGX/lVL/zoyTB5V/Mn+88/BrU57jB4zrI58PZk4r6MRDSQTf5H858UFKiDBmv
 yB7qLVbDRc6+GydGUD9WtZoIh8B/dgM=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-p3O9YApAPG6rYuk-RjJf7w-1; Wed, 23 Dec 2026 16:35:21 +0000
X-MC-Unique: p3O9YApAPG6rYuk-RjJf7w-1
X-Mimecast-MFC-AGG-ID: p3O9YApAPG6rYuk-RjJf7w_1798043720
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-3adef2bf843so7949741fa.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798043720; x=1798648520; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vjnlJhemCcrQOGCSM3J3N7cFbWkRU+/9Mjz7V+heKhs=;
 b=o1FZwSBn1Itc3N6ELSxO3JT8aehqugktw/qYI0tQb/BesKvNw7OrtcGNdURMMuYM5b
 zDyRHMr7H03xSgZ1S1ewqLijN1rDjYyUrK+oTd5W1F/4mxpqUzwOarslnWETvS5uPoST
 bdX38pAjARHr4GclxVoOXELeZxHXpZaQFWF331mmuKPZt7RlvcpvXFmYkCxLJrsRK6kO
 6PY4kXq5yiweg/dIoK79DcpPQLoobtnoIG9qXv0hMcWPCoN0y8fhP4ErPiq4I7BB8Js6
 00eQUR4TmYDjsu8W2lTpujgc6r204dmFWrBu5hew5PCXxovh7NsbzRWAFl4mTThPZd9L
 abpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043720; x=1798648520;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vjnlJhemCcrQOGCSM3J3N7cFbWkRU+/9Mjz7V+heKhs=;
 b=WQsXzTOvThJ6EGeZo+FjXiiI3tS/2Rig2iLBuvZ7Qyg2hAFbTiZH4yaZ1BMc6GN1Yk
 +OgrzBHGhDXMAS4O70EH4wAGuswA/0U22MAgLCalZX0MLpkKF3Y2aNcap9Tza/POo3cl
 JBuPWBTYQ6+RuCYsQMJqWQV+POMVuMJW0evsVUt7JJ+e1E0vbhVYiUx3ZeUR6dbIIoWY
 ZWkNBFE79W2ZJVGThyd/TFH+ys5WTSeMKywe+o3PCCsccu+g5SpTtGQKgNFYqxTwyUm5
 K/KTbLYcNZ28+Ayo6Yp7u5ONthyi6k1XOUrequC1/KCUdPWGLJsv7RRk9eIUEHtwehe8
 emoA==
X-Gm-Message-State: AB4q+uFTsb/1g/LtMdkreDTkuEGxCRdYtXMs1dP/nhtDcxyOpv7eXRM8
 fqW5fyrNkgemtO2/3b8qy8y9jjiJBS3fyUI2s0A45ubIUugR3HmqZvPbF3mKXSennfC1V46qDwf
 Rfy5//CchV/ptASbNEnHo/Rz/t5OYhB4jJ6UqwOxgNhY0JZV7p4eQba8l
X-Gm-Gg: AZFdTZeiLfmXu4iSi2bxyyzAVIRrtCUSr4eHoKroCbXDbuCmD0JbOtrXq9CBNkQnLnz
 9WpFCBwkqcaf5zM/MD+4PuErQanlarl1Fj2W93FxiRYvXbOA8WKGUASdCtyLVg2AHcV23k9sugI
 pVuFVc3wnfoqZ1q6g9Gty5VtBSp9vyknNXP++iiCH0LHPpY+kLijuc/mC4sx3hdT9Puj1lGwijO
 yIev30HA0EeHMof9M4Ou9kTlDmn/PSROAZvHiUtRw5c4+cvUlOjIq0TOHmuedCXrLJNi2cqLV8r
 o0YEoDqosxpqebW2tZzCYqrogF2zukKoYgnEDqW+eU9TxN28voMgHOZtFwsVpmZCS2/vKMiUXOc
 Uc0xILOR2oCtE9ts/NSqHJ4GirjYKY2dj821qK5r6c9R1tlLUZYgUQ3P+3GjG4yW978uUoBqtpm
 1hFC9MrO4tq4DDz/YrweEBH0ms1IU=
X-Received: by 2002:a05:651c:1a22:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3c253b5ddbcmr13670381fa.4.1798043719802; 
 Wed, 23 Dec 2026 08:35:19 -0800 (PST)
X-Received: by 2002:a05:651c:1a22:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3c253b5ddbcmr13670251fa.4.1798043719347; 
 Wed, 23 Dec 2026 08:35:19 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bf6ea53ce8sm26410761fa.5.2026.12.23.08.35.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 08:35:18 -0800 (PST)
Message-ID: <fe7166d0-2461-42d0-8ced-c8593ecea4be@redhat.com>
Date: Wed, 23 Dec 2026 17:35:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 16/28] hw/arm/smmuv3: Scope configuration invalidation
 by SEC_SID
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215101137.3426659-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215101137.3426659-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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



On 12/15/26 11:11 AM, Tao Tang wrote:
> Configuration cache entries are keyed by device and SEC_SID, but command
> invalidation must also select the matching security state.
> 
> Pass the target SEC_SID from the command's SSec field to the existing
> invalidation helpers. Use the composite key for single-device removal
> and match SEC_SID when invalidating a range of StreamIDs.
> Keep full-cache invalidation available for operations that require it.
> Include the issuing and target SEC_SID values in the affected traces.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  include/hw/arm/smmu-common.h |  5 +++--
>  hw/arm/smmu-common.c         | 41 ++++++++++++++++++++++++------------
>  hw/arm/smmuv3.c              | 17 ++++++++-------
>  hw/arm/trace-events          |  8 +++----
>  4 files changed, 43 insertions(+), 28 deletions(-)
> 
> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
> index 43c76488d96..6d468a8dc99 100644
> --- a/include/hw/arm/smmu-common.h
> +++ b/include/hw/arm/smmu-common.h
> @@ -277,8 +277,9 @@ void smmu_iotlb_inv_iova(SMMUState *s, int asid, int vmid, dma_addr_t iova,
>  void smmu_iotlb_inv_ipa(SMMUState *s, int vmid, dma_addr_t ipa, uint8_t tg,
>                          uint64_t num_pages, uint8_t ttl,
>                          SMMUSecSID sec_sid);
> -void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range);
> -void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev);
> +void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range,
> +                                SMMUSecSID sec_sid);
> +void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev, SMMUSecSID sec_sid);
>  /* Unmap the range of all the notifiers registered to any IOMMU mr */
>  void smmu_inv_notifiers_all(SMMUState *s);
>  
> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
> index 7a7db186286..6148e1555c3 100644
> --- a/hw/arm/smmu-common.c
> +++ b/hw/arm/smmu-common.c
> @@ -303,44 +303,57 @@ static gboolean smmu_hash_remove_by_vmid_ipa(gpointer key, gpointer value,
>             ((entry->iova & ~info->mask) == info->iova);
>  }
>  
> +typedef struct SMMUConfigInvRangeInfo {
> +    SMMUSIDRange sid_range;
> +    SMMUSecSID sec_sid;
> +} SMMUConfigInvRangeInfo;
> +
>  static gboolean
>  smmu_hash_remove_by_sid_range(gpointer key, gpointer value, gpointer user_data)
>  {
> -    SMMUConfigKey *config_key = (SMMUConfigKey *)key;
> -    SMMUDevice *sdev = config_key->sdev;
> -    uint32_t sid = smmu_get_sid(sdev);
> -    SMMUSIDRange *sid_range = (SMMUSIDRange *)user_data;
> +    SMMUConfigKey *config_key = key;
> +    SMMUConfigInvRangeInfo *info = user_data;
> +    uint32_t sid = smmu_get_sid(config_key->sdev);
>  
> -    if (sid < sid_range->start || sid > sid_range->end) {
> +    if (config_key->sec_sid != info->sec_sid ||
> +        sid < info->sid_range.start || sid > info->sid_range.end) {
>          return false;
>      }
> -    trace_smmu_config_cache_inv(sid);
> +    trace_smmu_config_cache_inv(config_key->sec_sid, sid);
>      return true;
>  }
>  
> -void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range)
> +void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range,
> +                                SMMUSecSID sec_sid)
>  {
> +    SMMUConfigInvRangeInfo info = {
> +        .sid_range = sid_range,
> +        .sec_sid = sec_sid,
> +    };
> +
>      trace_smmu_configs_inv_sid_range(sid_range.start, sid_range.end);
>      g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sid_range,
> -                                &sid_range);
> +                                &info);
>  }
>  
>  static gboolean smmu_hash_remove_by_sdev(gpointer key, gpointer value,
>                                           gpointer user_data)
>  {
> -    SMMUConfigKey *config_key = (SMMUConfigKey *)key;
> -    SMMUDevice *target = (SMMUDevice *)user_data;
> +    SMMUConfigKey *config_key = key;
>  
> -    if (config_key->sdev != target) {
> +    if (!smmu_config_key_equal(config_key, user_data)) {
>          return false;
>      }
> -    trace_smmu_config_cache_inv(smmu_get_sid(target));
> +    trace_smmu_config_cache_inv(config_key->sec_sid,
> +                                smmu_get_sid(config_key->sdev));
>      return true;
>  }
>  
> -void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev)
> +void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev, SMMUSecSID sec_sid)
>  {
> -    g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sdev, sdev);
> +    SMMUConfigKey key = smmu_get_config_key(sdev, sec_sid);
> +
> +    g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sdev, &key);
>  }
>  
>  void smmu_iotlb_inv_iova(SMMUState *s, int asid, int vmid, dma_addr_t iova,
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index e987ec57f56..aae83660b2f 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -998,12 +998,12 @@ static SMMUTransCfg *smmuv3_get_config(SMMUDevice *sdev, SMMUEventInfo *event,
>      return cfg;
>  }
>  
> -static void smmuv3_flush_config(SMMUDevice *sdev)
> +static void smmuv3_flush_config(SMMUDevice *sdev, SMMUSecSID sec_sid)
>  {
>      SMMUv3State *s = sdev->smmu;
>      SMMUState *bc = &s->smmu_state;
>  
> -    smmu_configs_inv_sdev(bc, sdev);
> +    smmu_configs_inv_sdev(bc, sdev, sec_sid);
>  }
>  
>  /* Do translation with TLB lookup. */
> @@ -1484,12 +1484,12 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>                  break;
>              }
>  
> -            trace_smmuv3_cmdq_cfgi_ste(sid);
> +            trace_smmuv3_cmdq_cfgi_ste(sec_sid, ssec, sid);
>              if (!smmuv3_accel_install_ste(s, sdev, sid, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -            smmuv3_flush_config(sdev);
> +            smmuv3_flush_config(sdev, ssec);
>  
>              break;
>          }
> @@ -1503,12 +1503,13 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              sid_range.start = sid & ~mask;
>              sid_range.end = sid_range.start + mask;
>  
> -            trace_smmuv3_cmdq_cfgi_ste_range(sid_range.start, sid_range.end);
> +            trace_smmuv3_cmdq_cfgi_ste_range(sec_sid, ssec,
> +                                             sid_range.start, sid_range.end);
>              if (!smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -            smmu_configs_inv_sid_range(bs, sid_range);
> +            smmu_configs_inv_sid_range(bs, sid_range, ssec);
>              break;
>          }
>          case SMMU_CMD_CFGI_CD:
> @@ -1530,8 +1531,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>                  break;
>              }
>  
> -            trace_smmuv3_cmdq_cfgi_cd(sid);
> -            smmuv3_flush_config(sdev);
> +            trace_smmuv3_cmdq_cfgi_cd(sec_sid, ssec, sid);
> +            smmuv3_flush_config(sdev, ssec);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
> index 8a14daa9252..8bf81284010 100644
> --- a/hw/arm/trace-events
> +++ b/hw/arm/trace-events
> @@ -24,7 +24,7 @@ smmu_iotlb_inv_vmid(int sec_sid, int vmid) "IOTLB invalidate sec_sid=%d vmid=%d"
>  smmu_iotlb_inv_vmid_s1(int sec_sid, int vmid) "IOTLB invalidate S1 sec_sid=%d vmid=%d"
>  smmu_iotlb_inv_iova(int sec_sid, int asid, uint64_t addr) "IOTLB invalidate sec_sid=%d asid=%d addr=0x%"PRIx64
>  smmu_configs_inv_sid_range(uint32_t start, uint32_t end) "Config cache INV SID range from 0x%x to 0x%x"
> -smmu_config_cache_inv(uint32_t sid) "Config cache INV for sid=0x%x"
> +smmu_config_cache_inv(int sec_sid, uint32_t sid) "Config cache INV sec_sid=%d sid=0x%x"
>  smmu_inv_notifiers_mr(const char *name) "iommu mr=%s"
>  smmu_iotlb_lookup_hit(int sec_sid, int asid, int vmid, uint64_t addr, uint32_t hit, uint32_t miss, uint32_t p) "IOTLB cache HIT sec_sid=%d asid=%d vmid=%d addr=0x%"PRIx64" hit=%d miss=%d hit rate=%d"
>  smmu_iotlb_lookup_miss(int sec_sid, int asid, int vmid, uint64_t addr, uint32_t hit, uint32_t miss, uint32_t p) "IOTLB cache MISS sec_sid=%d asid=%d vmid=%d addr=0x%"PRIx64" hit=%d miss=%d hit rate=%d"
> @@ -52,9 +52,9 @@ smmuv3_translate_success(const char *n, uint16_t sid, uint64_t iova, uint64_t tr
>  smmuv3_get_cd(uint64_t addr) "CD addr: 0x%"PRIx64
>  smmuv3_decode_cd(uint32_t oas) "oas=%d"
>  smmuv3_decode_cd_tt(int i, uint32_t tsz, uint64_t ttb, uint32_t granule_sz, bool had) "TT[%d]:tsz:%d ttb:0x%"PRIx64" granule_sz:%d had:%d"
> -smmuv3_cmdq_cfgi_ste(int streamid) "streamid= 0x%x"
> -smmuv3_cmdq_cfgi_ste_range(int start, int end) "start=0x%x - end=0x%x"
> -smmuv3_cmdq_cfgi_cd(uint32_t sid) "sid=0x%x"
> +smmuv3_cmdq_cfgi_ste(int sec_sid, int ssec, int streamid) "cmdq_sec_sid=%d ssec=%d streamid=0x%x"
> +smmuv3_cmdq_cfgi_ste_range(int sec_sid, int ssec, int start, int end) "cmdq_sec_sid=%d ssec=%d start=0x%x - end=0x%x"
> +smmuv3_cmdq_cfgi_cd(int sec_sid, int ssec, uint32_t sid) "cmdq_sec_sid=%d ssec=%d sid=0x%x"
>  smmuv3_config_cache_hit(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t perc) "Config cache HIT for sid=0x%x (hits=%d, misses=%d, hit rate=%d)"
>  smmuv3_config_cache_miss(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t perc) "Config cache MISS for sid=0x%x (hits=%d, misses=%d, hit rate=%d)"
>  smmuv3_range_inval(int sec_sid, int vmid, int asid, uint64_t addr, uint8_t tg, uint64_t num_pages, uint8_t ttl, bool leaf, int stage) "sec_sid=%d vmid=%d asid=%d addr=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" ttl=%d leaf=%d stage=%d"


