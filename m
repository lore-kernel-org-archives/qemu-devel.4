Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C671D606A686
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eu3/sBC1;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MiaMldRI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiwug-00006O-NS; Wed, 30 Dec 2026 11:52:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xiwub-0008WN-H8
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 11:52:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xiwuY-0003tq-Dy
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 11:52:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798649542;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/I7wED+Efjx4Tu0sWxgIYsfA3KPOya+cT94CQ5H2rxE=;
 b=eu3/sBC1zbSEkHS0XpE8hvnHdz+mSAo2rAY7ZEHnkBOTqEEOXLjDX+CIZtoOyHx2uFhsar
 Z23TvjLDA7GgOVsR1zkxn1oPYGbklprpTSdww77LtOvNERTy0eNasZL5kXLr6awQiQbnxS
 gQjHeOuQCMtnJLwhJ7WlCxIYj+0OUkY=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-91-gr9RfIqPN22h6aTSHzwx3w-1; Wed, 30 Dec 2026 16:52:15 +0000
X-MC-Unique: gr9RfIqPN22h6aTSHzwx3w-1
X-Mimecast-MFC-AGG-ID: gr9RfIqPN22h6aTSHzwx3w_1798649534
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-924912a7277so29117076d6.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 08:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798649534; x=1799254334; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/I7wED+Efjx4Tu0sWxgIYsfA3KPOya+cT94CQ5H2rxE=;
 b=MiaMldRIZ2kxeM8c2IBnJbw50dPH8mIoBYa3gahD6Wf5dZqY3qTYqPHWgpImbVBqkP
 XnqE9+K3tvH3zjTvJPNF57k8ytgg3jZ2nhmx06uVyNYuU6SJIDvj+QPc0VkxtYzSXUpI
 YTM3zCW+FKu0Jr8CEMoL4YFOZooAJRrRS9alqYfhM/J613c5blfHLHeHTnfBbHLqTPFI
 FFn0VdtyYQyyKNTBVt/iBSXfWk1L1nxptNNSbQb3jJbH9h7JxCGeIj5NdPM/yLBtbLtR
 DZd1ht4ZBnixctBKdWf4j/8GhnPbjZj1RE6XMUiU3/9ChHjb84Kze8689AktfNLXDqmN
 kYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798649534; x=1799254334;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/I7wED+Efjx4Tu0sWxgIYsfA3KPOya+cT94CQ5H2rxE=;
 b=dD2hfokGjf4v/qy1gNcQXriHzbruoQwDCmNcPTLtKIf0vkpeZd9jkSI0WA5DY9gFIT
 kSgqTogVH1sUExzd1Eu//FyLawLsBrjxF9nSFnoKKTtPx6DRJn10nnny41QW+f6Bu+H+
 bRpcNqKmfhcDVBA+C5BHOaMrHRDcB7M0dP2Qjzws80W3FJoIXmm+Iz7rn9UYh1EqOXky
 HycD8ykNNApn1tv3hlSnww7/MhIvRr6oj+iJ/1VXGuawzjP+r7UhXvRvqhk12jH3RYFB
 cEazTmFV66FCy67bxo94t3uM6CCkjxDIs8g7xYlvbl2ZBk0hf3UhJ4v+CKu8P1f4FYHS
 eZVA==
X-Forwarded-Encrypted: i=1;
 AL+hErGn2m+VnObDLwKDfeUSydPBuUQHVRgndXP1fqSf/YZ12WTyCmEW3B44WdHncou0CTkv8H5gYvnqh29K@nongnu.org
X-Gm-Message-State: AB4q+uEck5CFWEEEFTC6nELMQrOXjZh8VyUt6RlFJt1yobX9iaz7uomh
 777A2kM1L4oNy9lW8E083UN6OPg11fG9aDFOpa8OAsyZ+ztHOE6h8FJHPHpw6F/6TqLLbLqAmHm
 wOioQafVPEc+yvmmW3LM3YooRPraH7f6n+d//ClikpoR3iqCDdnbfjgkB
X-Gm-Gg: AZFdTZd0p7wPLyYlO7w++pqs/rj+JDWuOYvRZ1BHCj5tUBic5JquCYkfHt0uuoVw8Op
 OzGoEkHenhOn8FitpLVZRzFUn/Bg42/cWIMjIC6dcSswyBfzMRqR/tnetLrRwmD6X4k38Z8qvqe
 T2Rx9xVXewlge+zmRKAGlitwIHDHiyq69/5gX2ImsSDrxWMFjTgMGycoEHsVcx3QLKmZBVFP6QL
 qjtOdq7/JZ5mnGw7A5gCIW8ZPPpyIhkMVKVM5gHV6FK+i/ZmX8sdDn4+Ldvdjrm8RclZvSbE1DK
 sfKH2vS4Jq8ME3ZTKTltCT1xESYBGUMtRXMDvbCDNNnKhlPjHcqD8z7h/LK//a8vl8pZXu68GTn
 GOL+VeKqa+DMh2i1J6CzEg+fjsYlDrEdc+3rcPdLrpgp0K1fnV3uANnA=
X-Received: by 2002:a05:6214:1c4e:b0:924:9f1e:1439 with SMTP id
 6a1803df08f44-9249fe09788mr470538996d6.18.1798649533803; 
 Wed, 30 Dec 2026 08:52:13 -0800 (PST)
X-Received: by 2002:a05:6214:1c4e:b0:924:9f1e:1439 with SMTP id
 6a1803df08f44-9249fe09788mr470538556d6.18.1798649533281; 
 Wed, 30 Dec 2026 08:52:13 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15f87sm289122026d6.8.2026.12.30.08.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:52:12 -0800 (PST)
Date: Wed, 30 Dec 2026 11:52:11 -0500
From: Peter Xu <peterx@redhat.com>
To: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
Cc: farosas@suse.de, pbonzini@redhat.com, qemu-devel@nongnu.org
Subject: Re: [PATCH] migration: Keep MigrationState alive during device
 shutdown
Message-ID: <azU2u28Mhu0PW4sF@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261230150606.2147690-1-vsementsov@yandex-team.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230150606.2147690-1-vsementsov@yandex-team.ru>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 06:06:05PM +0300, Vladimir Sementsov-Ogievskiy wrote:
> When a VFIO device fails to stop during vm_shutdown(), its VM state
> change handler calls migration_file_set_error(). This takes the
> migration object's qemu_file_lock, which may already have been
> destroyed by migration_shutdown().
> 
> A VFIO stop timeout may trigger an assertion:
> 
>   ../util/qemu-thread-posix.c: qemu_mutex_lock_impl:
>   Assertion `mutex->initialized' failed.
> 
>   #6  __assert_fail
>   #7  qemu_mutex_lock_impl
>   #8  qemu_mutex_lock_impl
>   #9  qemu_lockable_mutex_lock
>   #10 qemu_lockable_lock
>   #11 qemu_lockable_auto_lock
>   #12 migration_file_set_error (ret=-110, ...)
>   #13 vfio_vmstate_change (..., running=false, state=RUN_STATE_SHUTDOWN)
>   #14 vm_state_notify (..., state=RUN_STATE_SHUTDOWN)
>   #15 do_vm_stop (state=RUN_STATE_SHUTDOWN, send_stop=false)
>   #16 vm_shutdown
>   #17 qemu_cleanup
>   #18 qemu_default_main
>   #19 main
> 
> Cancel migration early as before, but keep the main thread's reference
> until the end of qemu_cleanup() so device callbacks can report errors.

I recall once when I was looking at similar issues, I was trying to reset
current_migration to NULL using some singleton approach, but obviously that
didn't land (which I totally forgot which lands and which didn't..) so the
pointer is always non-null even if the object is freed..

What I was planning to do is to make all migration functions exported in
misc.h (available to non-migration code) to not crash even if s==NULL (for
case of vfio set file error, it'll just return immediately).

So indeed I don't think I have good alternatives, but still one nitpick
below,

> 
> Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
> ---
>  include/migration/misc.h |  1 +
>  migration/migration.c    | 11 ++++++++---
>  system/runstate.c        | 11 +++++++++--
>  3 files changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/include/migration/misc.h b/include/migration/misc.h
> index 86cc7eefd66..bdca95963e5 100644
> --- a/include/migration/misc.h
> +++ b/include/migration/misc.h
> @@ -55,6 +55,7 @@ void qemu_loadvm_start_load_thread(MigrationLoadThread function,
>  /* migration/migration.c */
>  void migration_object_init(void);
>  void migration_shutdown(void);
> +void migration_object_finalize(void);

Shall we not call it "finalize"?  finalize should be imo reserved for cases
where it really finalize an object, here afaiu we still don't know if the
object will be alive (migration thread holding another one)?

>  
>  bool migration_is_running(void);
>  bool migration_thread_is_self(void);
> diff --git a/migration/migration.c b/migration/migration.c
> index 5686209ab11..1a052c8959a 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -400,10 +400,10 @@ void migration_shutdown(void)
>      colo_shutdown();
>      /*
>       * Cancel the current migration - that will (eventually)
> -     * stop the migration using this structure
> +     * stop the migration using this structure.
> +     * Keep the structure alive until migration_object_finalize().
>       */
>      migration_cancel();
> -    object_unref(OBJECT(current_migration));
>  
>      /*
>       * Cancel outgoing migration of dirty bitmaps. It should
> @@ -419,6 +419,11 @@ void migration_shutdown(void)
>      dirty_bitmap_mig_cancel_incoming();
>  }
>  
> +void migration_object_finalize(void)
> +{
> +    object_unref(OBJECT(current_migration));
> +}
> +
>  /* For outgoing */
>  MigrationState *migrate_get_current(void)
>  {
> @@ -4061,7 +4066,7 @@ void migration_start_outgoing(MigrationState *s)
>  
>      /*
>       * Take a refcount to make sure the migration object won't get freed by
> -     * the main thread already in migration_shutdown().
> +     * the main thread in migration_object_finalize().
>       *
>       * The refcount will be released at the end of the thread function.
>       */
> diff --git a/system/runstate.c b/system/runstate.c
> index 56bfc5b07da..d2a7d8fb71f 100644
> --- a/system/runstate.c
> +++ b/system/runstate.c
> @@ -1140,8 +1140,8 @@ void qemu_cleanup(int status)
>      gdb_exit(status);
>  
>      /*
> -     * cleaning up the migration object cancels any existing migration
> -     * try to do this early so that it also stops using devices.
> +     * Cancel any existing migration early so that it stops using
> +     * devices.
>       */
>      migration_shutdown();
>  
> @@ -1179,5 +1179,12 @@ void qemu_cleanup(int status)
>      qemu_chr_cleanup();
>      qemu_display_cleanup();
>      user_creatable_cleanup();
> +
> +    /*
> +     * Device shutdown callbacks can still report migration errors
> +     * until this point.
> +     */
> +    migration_object_finalize();
> +
>      /* TODO: unref root container, check all devices are ok */
>  }
> -- 
> 2.43.0
> 

-- 
Peter Xu

