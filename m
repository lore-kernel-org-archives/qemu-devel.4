Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB9A606A698
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DTg3Pggw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Op94Nha4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgqHv-0005v8-4Z; Thu, 24 Dec 2026 16:23:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqHt-0005uw-QA
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:23:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xgqHq-0002j4-Le
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 16:23:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798147425;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=F5BNI9VPOIDbcj+/SQic3Q3b/d50kLgmLCcbdRFS4FE=;
 b=DTg3Pggw/i6Bz9z4CxrhXLBQnfwhM3iN5NfP89WimcF0PZz5W4CS0XC3lqMvqlajiBZCt6
 1XkVyaoJLk7joTbF+6YA3ZEL7w0nmBC0PqVFnAxnx9xJFHfCxdd0XtRcddTj0WPeNrjb0H
 XrIb4Z+Ijylgj1NlIM0pnwdn0QfcgZo=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-669-K_wWN52YPI-VKj4f6Rf5TQ-1; Thu, 24 Dec 2026 21:23:43 +0000
X-MC-Unique: K_wWN52YPI-VKj4f6Rf5TQ-1
X-Mimecast-MFC-AGG-ID: K_wWN52YPI-VKj4f6Rf5TQ_1798147423
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94c91069873so595777185a.2
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798147423; x=1798752223; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=F5BNI9VPOIDbcj+/SQic3Q3b/d50kLgmLCcbdRFS4FE=;
 b=Op94Nha4BBfcW0SPL3lBkKb6Vkbu4F5aQ2QdZO39EBntNWZY98XFJsXF86861yFIFF
 e+oePCZVHBRBR4rPHWcd8t2BCJV2LnNRo5Fjr6/qqMBl+KA7pIjeEN7jrwafje2YhocS
 +v2QPqPlmzM37IJevFdiT6krw1BHkPro3N2W6WoWERxWslU7GxmmNF2SXxu6LgrpeiqG
 Bw4HXT6eDHlsAfhmdrBTW+A/prDelsxaBmgcw2zVoaWAjs/ARae1sL/q60p3GkhMFysC
 rz21Myl8g1FKA1O+UwbmqSefxxo9mWTF5VDmUb0/Fk4yeMg4npQmF5zUc80rETusspYG
 +6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798147423; x=1798752223;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F5BNI9VPOIDbcj+/SQic3Q3b/d50kLgmLCcbdRFS4FE=;
 b=JC3jxJosjYArEcPqDOpC/8dDCCWR2RPcckeSd+mhuJstV/1LBriKbq3Jw+il4Rw3+j
 5BeoNMi+X/ZX2hF+aCU/lXrXZa5e4uKGHR9+97MO2yQ7BbsxbM8Dkwxm6jFVwH/Y/eKK
 5cg0jQ/T5OTfk1c1riz9jp/U45t9NTgtn6YCCoZP9KISRqodOiT/PtEVrHkzZOuYMoAz
 JXnVFZDiA7RErkg8v3lRJNWLvhw504B1Hio7js8//zUXulFsJXFB0LturfvQQ2L8RurT
 F4irJwZmq7UfDCd4jZ9d4tyJdgViSZ4sNK8DpY7299zEldzHed1noAX6QF1VRyw0jHJZ
 9bmA==
X-Gm-Message-State: AB4q+uEnNTRjKtg0AgcxBhV5W+echIU9eIFvsz+cmcqciItO6cYKTwZw
 NFZjwp6+cK2EqXns9pPQPFqGvQw9LA8UCygYVGuCrcG2Mcu/aniBli/nCUj/Ie8XBRSfRv5zLDe
 WkfZVcLWy9LHT5YxPBjcIBxlIaLjOw5yMJovXvooCLjJp31gJTreZTg0K
X-Gm-Gg: AZFdTZex4spr0kFlJkOIjLO0BzBPgrfbMsp65KIh+w0Slto6KpIfzN+qT+2C7jDDGVg
 22RT6clZdxpS0RQOqkRG1BnF6vNSraMksRkIIgs9fsiq09DpzCMBsJo5cWaxexQyZBJPZVKMtDw
 KV7SoRtd+4Ue8flPDXNzhU8lYzIaROA4J3YVQyfvRLWmLtjxXL5e1kxwnvPkdxX3YzRlL7U3dfQ
 MnOTQpvxx68yNO585qGKH/YNnQlmDb/7xST4IEP1DVDqN3dCg0XfQAXkyk5U9THCn4WojyBgx9r
 7KW0rIDfC0l3wuoIBF8nvj22YEtYz9e/7sl5a78JpOF0lIJrYJyGR3jfRW/Cf3yfaSPF7WGET46
 CRJTHZy9lWL9Y+IjNn9B/bS2q0Pywh/vN6oeFcc1XqTbtaOCB4Qtm3Iw=
X-Received: by 2002:a05:620a:258b:b0:953:35d7:dda3 with SMTP id
 af79cd13be357-95628aaae98mr1925279585a.12.1798147422643; 
 Thu, 24 Dec 2026 13:23:42 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:953:35d7:dda3 with SMTP id
 af79cd13be357-95628aaae98mr1925275385a.12.1798147422056; 
 Thu, 24 Dec 2026 13:23:42 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9582b99f58dsm374838585a.43.2026.12.24.13.23.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:23:41 -0800 (PST)
Date: Thu, 24 Dec 2026 16:23:39 -0500
From: Peter Xu <peterx@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: qemu-devel@nongnu.org, david@kernel.org, imammedo@redhat.com,
 maciej.szmigiero@oracle.com, farosas@suse.de, mark.kanda@oracle.com,
 bchaney@akamai.com, pierrick.bouvier@oss.qualcomm.com,
 alex@shazbot.org, clg@redhat.com, yi.l.liu@intel.com,
 eric.auger@redhat.com, zhenzhong.duan@intel.com, mst@redhat.com,
 cohuck@redhat.com, pbonzini@redhat.com, armbru@redhat.com,
 eblake@redhat.com
Subject: Re: [PATCH 09/21] migration/cpr-luo: add LUO fd VMStateDescription
Message-ID: <ay2NW7zCDjTJc4bG@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261012235727.398133-1-dongli.zhang@oracle.com>
 <20261012235727.398133-10-dongli.zhang@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261012235727.398133-10-dongli.zhang@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 12, 2026 at 11:56:05PM +0000, Dongli Zhang wrote:
> Instead of reusing vmstate_cpr_fd and vmstate_cpr_state, add a new cpr-luo
> specific VMStateDescription for LUO file descriptors.
> 
> In this way, we won't need to worry about version and compatibility issues.
> 
> As only LUO file descriptors are migrated to the new instance, we don't
> need to save or load CprFd->luo.
> 
> When cpr-exec or cpr-transfer is used, the original vmstate_cpr_fd is used.
> 
> Signed-off-by: Dongli Zhang <dongli.zhang@oracle.com>
> ---
>  include/migration/cpr.h |  1 +
>  migration/cpr.c         | 46 +++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 45 insertions(+), 2 deletions(-)
> 
> diff --git a/include/migration/cpr.h b/include/migration/cpr.h
> index 425f6ee956..3bfe91f10f 100644
> --- a/include/migration/cpr.h
> +++ b/include/migration/cpr.h
> @@ -17,6 +17,7 @@
>  #define QEMU_CPR_FILE_MAGIC     0x51435052
>  #define QEMU_CPR_FILE_VERSION   0x00000001
>  #define CPR_STATE "CprState"
> +#define CPR_LUO_STATE "CprLuoState"
>  
>  typedef struct CprFd {
>      char *name;
> diff --git a/migration/cpr.c b/migration/cpr.c
> index 9b6b85cedd..eaaca6d47d 100644
> --- a/migration/cpr.c
> +++ b/migration/cpr.c
> @@ -41,6 +41,18 @@ static const VMStateDescription vmstate_cpr_fd = {
>      }
>  };
>  
> +static const VMStateDescription vmstate_cpr_luo_fd = {
> +    .name = "cpr luo fd",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .fields = (VMStateField[]) {
> +        VMSTATE_UINT32(namelen, CprFd),
> +        VMSTATE_VBUFFER_ALLOC_UINT32(name, CprFd, 0, NULL, namelen),
> +        VMSTATE_INT32(id, CprFd),

So I assume the major structure of cpr fd should be the same, except that
here you need to pass over the token instead of the fd.

If you see vmstate_info_fd, it already contains "hacks" doing different
things based on cpr modes when save/load.

IMHO if you can simply squeeze token into the fd it'll do the same thing...
then we keep the hack the same place.  I hope u32 is enough for token too.

Then you can drop all the duplicated code, including the new vmsd.

Thoughts?

> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
>  static guint cpr_fd_hash(gconstpointer v)
>  {
>      const CprFd *elem = v;
> @@ -85,11 +97,16 @@ static int cpr_fd_pre_save(void *opaque)
>      CprState *state = (CprState *)opaque;
>      GHashTableIter iter;
>      CprFd *elem;
> +    MigMode mode = migrate_mode();
>  
>      QLIST_INIT(&state->fds);
>  
>      g_hash_table_iter_init(&iter, get_cpr_fds_hash());
>      while (g_hash_table_iter_next(&iter, (gpointer *)&elem, NULL)) {
> +        if (mode == MIG_MODE_CPR_LUO && !elem->luo) {
> +            continue;
> +        }
> +
>          QLIST_INSERT_HEAD(&state->fds, elem, next);
>      }
>  
> @@ -104,6 +121,10 @@ static int cpr_fd_post_load(void *opaque, int version_id)
>      while ((elem = QLIST_FIRST(&state->fds))) {
>          QLIST_REMOVE(elem, next);
>  
> +        if (cpr_get_incoming_mode() == MIG_MODE_CPR_LUO) {
> +            elem->luo = true;
> +        }
> +
>          /*
>           * Preserve legacy QLIST lookup semantics if duplicate keys exist in
>           * the incoming stream: the first matching entry wins.
> @@ -214,6 +235,18 @@ bool cpr_walk_fd(cpr_walk_fd_cb cb)
>      return true;
>  }
>  
> +static const VMStateDescription vmstate_cpr_luo_state = {
> +    .name = CPR_LUO_STATE,
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .pre_save = cpr_fd_pre_save,
> +    .post_load = cpr_fd_post_load,
> +    .fields = (VMStateField[]) {
> +        VMSTATE_QLIST_V(fds, CprState, 1, vmstate_cpr_luo_fd, CprFd, next),
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
>  /*************************************************************************/
>  static const VMStateDescription vmstate_cpr_state = {
>      .name = CPR_STATE,
> @@ -256,6 +289,15 @@ bool cpr_is_incoming(void)
>      return incoming_mode != MIG_MODE_NONE;
>  }
>  
> +static const VMStateDescription *cpr_state_vmsd(MigMode mode)
> +{
> +    if (mode == MIG_MODE_CPR_LUO) {
> +        return &vmstate_cpr_luo_state;
> +    }
> +
> +    return &vmstate_cpr_state;
> +}
> +
>  bool cpr_state_save(MigrationChannel *channel, Error **errp)
>  {
>      QEMUFile *f;
> @@ -278,7 +320,7 @@ bool cpr_state_save(MigrationChannel *channel, Error **errp)
>      qemu_put_be32(f, QEMU_CPR_FILE_MAGIC);
>      qemu_put_be32(f, QEMU_CPR_FILE_VERSION);
>  
> -    if (!vmstate_save_vmsd(f, &vmstate_cpr_state, &cpr_state, 0, errp)) {
> +    if (!vmstate_save_vmsd(f, cpr_state_vmsd(mode), &cpr_state, 0, errp)) {
>          qemu_fclose(f);
>          return false;
>      }
> @@ -340,7 +382,7 @@ bool cpr_state_load(MigrationChannel *channel, Error **errp)
>          return false;
>      }
>  
> -    if (!vmstate_load_vmsd(f, &vmstate_cpr_state, &cpr_state, 1, errp)) {
> +    if (!vmstate_load_vmsd(f, cpr_state_vmsd(mode), &cpr_state, 1, errp)) {
>          qemu_fclose(f);
>          return false;
>      }
> -- 
> 2.43.5
> 

-- 
Peter Xu

