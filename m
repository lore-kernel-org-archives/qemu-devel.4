Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B97606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Idwohgsv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C+01uSeV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj0o1-0003cQ-DI; Wed, 30 Dec 2026 16:01:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xj0nz-0003bw-RM
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 16:01:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xj0nx-0008T3-AE
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 16:01:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798664511;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UVFcPeFYnbmT6qeyyNXNM75ehoNSkPMmy///1HN6FrM=;
 b=IdwohgsvXS7wn9hEojAvTBDtbgFSEugExqFxgB3pr6vQEZVlzjRXPO+CoxbV118DtDOnUF
 EgprIVPNaWHGftGXbzOZWo1OJiu2Z2E4zp+zBlLCnRpmMpIjrH776TuQ2KeaOJT0YyVdOu
 4sgiBk60RhGH0XfIIa8LKsYc61utOcM=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-157-x6SglIbXO9OAAP-vQg0AZA-1; Wed, 30 Dec 2026 21:01:49 +0000
X-MC-Unique: x6SglIbXO9OAAP-vQg0AZA-1
X-Mimecast-MFC-AGG-ID: x6SglIbXO9OAAP-vQg0AZA_1798664508
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-953c4593936so1460440385a.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 13:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798664508; x=1799269308; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UVFcPeFYnbmT6qeyyNXNM75ehoNSkPMmy///1HN6FrM=;
 b=C+01uSeV8GD62AlZsXOvD5pSQrNacsQW66yAE15oOavnpmkvS5ymSWfnoEnQmaNNHl
 1jNflzgQ+uijfdAzYh+jLFSf7j/nzrp9LnIMVG9ZoV/52h8dUGG88a963GONX++TOVlr
 cbi/4janV0t5G1Atpd/A4UNIrz8sEsOzmXTZGYY8SKz/e5868BvEMXBerJo7912ciISZ
 ErRb6CnngE6ahicpUCnwBz05kosn4lxVkzj+Sr2dn716SyTzPajbxkApJ5kOGfYzROZJ
 LZWfB0Qg4UZ3yMBpAZ4bPeUXMsJVJYBleuQ42ZK4a7jpazV1lt3hArvhwt2mSRlVeGeg
 0pyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798664508; x=1799269308;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UVFcPeFYnbmT6qeyyNXNM75ehoNSkPMmy///1HN6FrM=;
 b=V1VRWmSa6vDTEDvx9D1o8FRggRzhgcfwSCEixGoiIYowDCvLhYXnIS8ZC/NMs5N999
 B4/XG6UArK4guDxPXqBkib/lZyzH+7m4Ow40oNzXlJvyOUi9R1PP2nP+preR0uMCtjWi
 PncLEtWZZeNhsxm2byyoRAJO22TLHuMCMWrVnxGYPAuTxuXdFbLDNd4ssdDWpyAmZReM
 U8ydfDivgNnwO0+sW4Hz9D7P1yqtSE+aeaZUZzdSCdJ+rpB7qKyTy1Ecqffk9ICKON/V
 mqOhQ+TCks+gOvFkqY0SBMczZAgBwcbyirY88LbEPEolSGeIOU5b1RkgfTAjJpZU69Ll
 Sj+w==
X-Forwarded-Encrypted: i=1;
 AL+hErFOwFggqGy4YMs+i2RQYlCI85VrkfBmR7XXTYnr0Ddf+31Wz12at06mX4iMBwlaJYYPwBzCUZB/Y3n9@nongnu.org
X-Gm-Message-State: AB4q+uFP+L0LLGEmYIdXtJnP0JDdAU+oCekm1yVzZWhTIaedfdyX9ZDw
 DYa78A5V0YUFCMhqsva8NdPth+cno6cUSXd8QGdLNqCpkxrMKsaS3XLbJAyEqOB0ZeT6A5jdAGO
 GdHgDd4r5gPoz8tq65bKyv1pdjSq2kgFv4YpxtPrXXea4srjapC3GbTcm
X-Gm-Gg: AZFdTZdHf8rJqsNVvtVWdfH0pBtvSj7+xUqWu/nHm2652SLCNf2UaBe4KfajP74GZl0
 +FDYN8XgFpkdzZ02qWYoSpMX2TYmRY8/27D4zxHMeupbke4AqlUJToBYXsJ36MInHCMjmC5j44L
 stKGCPgTsiYwRkoCLXOdI2xWUkRKzpqLf/Lns9oRR66OpJmYA+5NCzwDVFJ9iecn8QB/upTEPuV
 wIkkBmEzwjsO0i0ajJlMZaTv4y8ydoYvowEezLGPylBNY7hSBxsel/SNhhXyNRujj1BYyJ29M3g
 24v3BYHDwHThFvyWn5MSIhPOeziTsNYYCrRm5fiDOTv9uVss83Z7/IVRRkeM48W/VQ0go/aNCQ0
 6fpPkYVU9PDh5zOYaKfAxAfX8VkzaVToKURiTvzZ3MJ0FyedDOjqYKE8=
X-Received: by 2002:a05:620a:3722:b0:95e:e6f9:4df0 with SMTP id
 af79cd13be357-95ee6f94e1dmr2836858685a.82.1798664508284; 
 Wed, 30 Dec 2026 13:01:48 -0800 (PST)
X-Received: by 2002:a05:620a:3722:b0:95e:e6f9:4df0 with SMTP id
 af79cd13be357-95ee6f94e1dmr2836853085a.82.1798664507704; 
 Wed, 30 Dec 2026 13:01:47 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df9f6b37sm2633456985a.25.2026.12.30.13.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:01:47 -0800 (PST)
Date: Wed, 30 Dec 2026 16:01:46 -0500
From: Peter Xu <peterx@redhat.com>
To: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
Cc: farosas@suse.de, pbonzini@redhat.com, qemu-devel@nongnu.org
Subject: Re: [PATCH] migration: Keep MigrationState alive during device
 shutdown
Message-ID: <azVxOrOWp-h_x6Rp@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261230150606.2147690-1-vsementsov@yandex-team.ru>
 <azU2u28Mhu0PW4sF@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <0e52e55b-6f4a-43ce-a57e-5a2ef2f11813@yandex-team.ru>
 <azVU9JB8DG0EIzJ0@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <584c71e6-c780-426b-985f-e49d4d0d40de@yandex-team.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <584c71e6-c780-426b-985f-e49d4d0d40de@yandex-team.ru>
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

On Wed, Dec 30, 2026 at 11:28:23PM +0300, Vladimir Sementsov-Ogievskiy wrote:
> On 30.12.26 22:01, Peter Xu wrote:
> > On Wed, Dec 30, 2026 at 09:10:28PM +0300, Vladimir Sementsov-Ogievskiy wrote:
> > > On 30.12.26 19:52, Peter Xu wrote:
> > > > On Wed, Dec 30, 2026 at 06:06:05PM +0300, Vladimir Sementsov-Ogievskiy wrote:
> > > > > When a VFIO device fails to stop during vm_shutdown(), its VM state
> > > > > change handler calls migration_file_set_error(). This takes the
> > > > > migration object's qemu_file_lock, which may already have been
> > > > > destroyed by migration_shutdown().
> > > > > 
> > > > > A VFIO stop timeout may trigger an assertion:
> > > > > 
> > > > >     ../util/qemu-thread-posix.c: qemu_mutex_lock_impl:
> > > > >     Assertion `mutex->initialized' failed.
> > > > > 
> > > > >     #6  __assert_fail
> > > > >     #7  qemu_mutex_lock_impl
> > > > >     #8  qemu_mutex_lock_impl
> > > > >     #9  qemu_lockable_mutex_lock
> > > > >     #10 qemu_lockable_lock
> > > > >     #11 qemu_lockable_auto_lock
> > > > >     #12 migration_file_set_error (ret=-110, ...)
> > > > >     #13 vfio_vmstate_change (..., running=false, state=RUN_STATE_SHUTDOWN)
> > > > >     #14 vm_state_notify (..., state=RUN_STATE_SHUTDOWN)
> > > > >     #15 do_vm_stop (state=RUN_STATE_SHUTDOWN, send_stop=false)
> > > > >     #16 vm_shutdown
> > > > >     #17 qemu_cleanup
> > > > >     #18 qemu_default_main
> > > > >     #19 main
> > > > > 
> > > > > Cancel migration early as before, but keep the main thread's reference
> > > > > until the end of qemu_cleanup() so device callbacks can report errors.
> > > > 
> > > > I recall once when I was looking at similar issues, I was trying to reset
> > > > current_migration to NULL using some singleton approach, but obviously that
> > > > didn't land (which I totally forgot which lands and which didn't..) so the
> > > > pointer is always non-null even if the object is freed..
> > > > 
> > > > What I was planning to do is to make all migration functions exported in
> > > > misc.h (available to non-migration code) to not crash even if s==NULL (for
> > > > case of vfio set file error, it'll just return immediately).
> > > > 
> > > > So indeed I don't think I have good alternatives, but still one nitpick
> > > > below,
> > > > 
> > > > > 
> > > > > Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
> > > > > ---
> > > > >    include/migration/misc.h |  1 +
> > > > >    migration/migration.c    | 11 ++++++++---
> > > > >    system/runstate.c        | 11 +++++++++--
> > > > >    3 files changed, 18 insertions(+), 5 deletions(-)
> > > > > 
> > > > > diff --git a/include/migration/misc.h b/include/migration/misc.h
> > > > > index 86cc7eefd66..bdca95963e5 100644
> > > > > --- a/include/migration/misc.h
> > > > > +++ b/include/migration/misc.h
> > > > > @@ -55,6 +55,7 @@ void qemu_loadvm_start_load_thread(MigrationLoadThread function,
> > > > >    /* migration/migration.c */
> > > > >    void migration_object_init(void);
> > > > >    void migration_shutdown(void);
> > > > > +void migration_object_finalize(void);
> > > > 
> > > > Shall we not call it "finalize"?  finalize should be imo reserved for cases
> > > > where it really finalize an object, here afaiu we still don't know if the
> > > > object will be alive (migration thread holding another one)?
> > > 
> > > Agree. Hmm.
> > > 
> > > migration_object_unref() ?
> > 
> > Sure, or _release? No strong feelings.
> > 
> > It's just that no matter which one we use, it'll be only cosmetic to
> > release a refcount at the end of main()..  which is a shame, imho. Said so,
> > no objection fixing the crash first; I assume keeping one unref is still
> > better than doing nothing..
> > 
> 
> OK. I agree that the patch is not elegant, but it reflects reality :)
> 
> Could you then queue this patch with the function renamed to
> migration_object_release()?

Sure, I queued it with the rename.

> 
> In my opinion, a better long-term solution would be to get rid of
> migration_file_set_error() and rework error reporting to use
> ret + errp pattern. And if this is not enough, VFIO could remember
> that it failed to stop and then fail migration when saving the device state.
> Having a generic mechanism with only one user seems wrong to me.
> 
> But that would require a lot more work, as would reworking access to
> the migration object to use some thread-safe ref/unref mechanism.

Feel free to have a look whenever you have time.

Thanks,

-- 
Peter Xu

