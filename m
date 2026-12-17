Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538931;
	b=p4AsDyyjolCQWfZOZ8ORAw7DbyKjGvyynOY2wga7CvNSPMQ5E8y6ZkdyRl7WsghKFW/M
	 d/En10FCIuMxcrUy3iUiv8P/PQXcb+fTvTtuyMVuSFOqMdDGamDX+jiGTVitOE8T0njn/
	 OME/9FIWpcf3D6kobR+O8hYjpGgmLPa/9lg35xP/fJekk0YMZvXTFNu2EBRFpSdLkpXYs
	 7G/n8Ru51OwDSWRA4E/oLBn6eSCGzzb/tqMraLVnhP166gsmtfwiDZaZRtU4Mo37vIKpb
	 vabWTqljGvK1fGk/JYTN7u7OIQs58/m7rHiB1zsNyACpSL87IDyZQtw5u7LdVDNidUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HwkwxIPd5IMqdvfQrNHoyB7Naze1uaivw9HfHu039zc=;
	b=Vhhvts7u0JHD7m6lLQEvEb37t7OAjK1O0tYYRjONoUf44R2k77OjxLexEgo4qRj2vN8P
	 tu2VpO1LO67dcbVPQL4h8C6PBUJGF5DdRal+/w4LnsBl7jo5ngNhYqP794rq886D97Ndn
	 koTdhFa5+H0ehg9RCfCFJTZHWUKD0hS/Mmxx5EqlmkEfLGNFatd8AE2o1GdhoV/+ORntj
	 oUbaf3oydc0zgxVfpMD+c4kSP75QJB6h2XqCQbEUzDPihk+LSVWaeWR2F0BnYwREtFgYv
	 LDlZAJbD+a4RvaJfY8LseYgtyt4/Ajcc/GoeXhi7vU8DQjPymE2wulQMs6XbV14dmHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrITRVwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA27B606A31D;
	Thu, 17 Dec 2026 20:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrITRVwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492271F000DB;
	Thu, 17 Dec 2026 20:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538931;
	bh=HwkwxIPd5IMqdvfQrNHoyB7Naze1uaivw9HfHu039zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LrITRVwaHXBpyA2iu2eOEEQ5s5WWcmV/4phUYT/1UTFs5jQkLceF7/MZm8SJW5O7Y
	 kKgh3gCiW3i6yKZpsCFhW/1De+Yb0EEKHOztUvMpWxdTAXcRg6J5v0GCwGPSs2oOki
	 9P8CZV2m+d6cJZ+Du3ylkIi11/mZSfzAFBtlfN+hpNDCNgZbad9GFmmmImOYZFXbVa
	 qFtfm+iA7oVvUdxRFkIl4pCgwj7kte/z4L0p+pJ70WCQQPuXVRM3j7RM4a7j7thUaV
	 GzRttL8BeREgDqFheFnFnTo8GtClVTIdz7hoI7Xmxq6VCpSGV0mb45c6s4YPxPuJsA
	 9r8J2PO6wxxNw==
Message-ID: <sashiko-outbox-276175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 15/15] selftests: test the seals of sockets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri Slaby" <jirislaby@gmail.com>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-b4-ofd-seals-v2-15-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-15-96cfcda62dbf@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:22:09 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] selftests/ofd_seals: dropping -pthread from CFLAGS breaks
  seals.c build
- [Low] selftests/ofd_seals: SO_DEVMEM_DONTNEED fallback 80 is wrong on
  parisc/sparc
- [Low] selftests/ofd_seals: compat_entry() skips on int80_works() error
  return
- [Low] selftests/ofd_seals: missing stddef.h include for offsetof() in
  addr.c
- [Low] selftests/ofd_seals: owner_stays() probes CAP_CHOWN with
  hardcoded uid/gid 1
- [Low] selftests/ofd_seals: ring_run_sqe() conflates ring errors with
  CQE results
- [Low] selftests/ofd_seals: ring_init() callers format errno and bypass
  ring_exit()
- [Low] selftests/ofd_seals: in_child() duplicates wait_for() from
  ofd_seals_test.h
- [Low] selftests/ofd_seals: failed EXPECT_EQ send/recv can hang or
  close invalid fd
--

commit 0d73ba41f7ba26daf4ede82a455fa6ca5d279dab
Author: Josef Bacik <josef@bacik.io>

selftests: test the seals of sockets

This commit adds selftests for F_OFD_SEAL_ADDR and F_OFD_SEAL_SOCKOPT
covering standard socket calls, io_uring, and x86_64 32-bit compat syscalls,
along with shared loopback and io_uring helpers.

> diff --git a/tools/testing/selftests/ofd_seals/Makefile b/tools/testing/s=
elftests/ofd_seals/Makefile
> index 3755a2431f271..889dfb3a4ffd5 100644
> --- a/tools/testing/selftests/ofd_seals/Makefile
> +++ b/tools/testing/selftests/ofd_seals/Makefile
> @@ -1,7 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0
> -CFLAGS +=3D -Wall -O2 -g -pthread $(KHDR_INCLUDES)
> +CFLAGS +=3D -Wall -O2 -g $(KHDR_INCLUDES)

[Severity: Medium]
Does dropping -pthread from CFLAGS break building seals.c?

TEST_GEN_PROGS builds every .c file in this directory, and seals.c still
calls pthread_create() and pthread_join() in who_may_add_a_seal.  Because
tools/testing/selftests/lib.mk does not pass -pthread or -lpthread, linking
seals.c fails with undefined references on toolchains where libpthread is a
separate library.

> diff --git a/tools/testing/selftests/ofd_seals/addr.c b/tools/testing/sel=
ftests/ofd_seals/addr.c
> new file mode 100644
> index 0000000000000..efc537dc593b0
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/addr.c

[ ... ]

> +TEST(unix_datagram)
> +{
> +	struct sockaddr_un sun =3D { .sun_family =3D AF_UNIX };
> +	int sv[2], fd;
> +	char c;
> +
> +	/* An abstract name, so nothing is left in a directory. */
> +	snprintf(sun.sun_path + 1, sizeof(sun.sun_path) - 1, "ofd-seals-%d",
> +		 getpid());
> +	fd =3D socket(AF_UNIX, SOCK_DGRAM, 0);
> +	ASSERT_LE(0, fd);
> +	ASSERT_EQ(0, bind(fd, (struct sockaddr *)&sun,
> +			  offsetof(struct sockaddr_un, sun_path) + 1 +
> +			  strlen(sun.sun_path + 1)));

[Severity: Low]
Is <stddef.h> missing for offsetof()?  Neither addr.c nor any of its local
or harness headers includes <stddef.h>, so this fails to compile against C
libraries such as musl that do not transitively expose offsetof().

[ ... ]

> +TEST(io_uring)
> +{
> +	struct sockaddr_in sin, to;
> +	struct io_uring_sqe sqe;
> +	struct ring ring;
> +	int fd, rfd;
> +
> +	if (ring_init(&ring))
> +		SKIP(return, "no io_uring: %s", strerror(errno));

[ ... ]

> +	close(fd);
> +	close(rfd);
> +	close(ring.fd);
> +}

[Severity: Low]
Should this capture the negative errno returned by ring_init() and tear down
with ring_exit(&ring)?

ring_init() saves -errno before calling close(r->fd) on mmap failure, so
formatting thread-local errno here can print a stale or clobbered error
string, and close(ring.fd) bypasses the shared ring_exit() helper.
io_uring_accept and sockopt.c's io_uring test have the same pattern.

[ ... ]

> +#ifdef __x86_64__
> +TEST(compat_entry)
> +{
> +	struct sockaddr_in *sin =3D low_page();
> +	int fd;
> +	long ret;
> +
> +	ASSERT_NE(NULL, sin);
> +	fd =3D socket(AF_INET, SOCK_STREAM, 0);
> +	ASSERT_LE(0, fd);
> +	loopback(sin, 0);
> +	if (int80_works() !=3D 1)
> +		SKIP(return, "no 32-bit system calls on this kernel");

[Severity: Low]
Will checking int80_works() !=3D 1 turn a probe failure into a skip?

int80_works() returns 0 when 32-bit int 0x80 emulation is unavailable and -1
when fork(), waitpid(), or the getpid() check fails.  Skipping on -1 masks a
broken 32-bit syscall entry instead of failing the test, unlike ioctl.c and
seals.c which skip only on 0 and assert 1.  compat_entry in sockopt.c does
the same.

> diff --git a/tools/testing/selftests/ofd_seals/sock_util.h b/tools/testin=
g/selftests/ofd_seals/sock_util.h
> new file mode 100644
> index 0000000000000..3165f6d997a34
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/sock_util.h

[ ... ]

> +static inline int in_child(int (*fn)(int), int fd)
> +{
> +	int status;
> +	pid_t pid =3D fork();
> +
> +	if (pid < 0)
> +		return -1;
> +	if (!pid)
> +		_exit(fn(fd));
> +	if (waitpid(pid, &status, 0) !=3D pid || !WIFEXITED(status))
> +		return -1;
> +	return WEXITSTATUS(status);
> +}

[Severity: Low]
Can in_child() reuse wait_for(pid) from ofd_seals_test.h instead of
duplicating the waitpid() and WIFEXITED() check?

> +/* Run the request in @sqe and return its result: what the call would re=
turn. */
> +static inline int ring_run_sqe(struct ring *r, const struct io_uring_sqe=
 *sqe)
> +{
> +	int res, err;
> +
> +	*ring_sqe(r) =3D *sqe;
> +	err =3D ring_run(r, &res);
> +	return err ? err : res;
> +}

[Severity: Low]
Can conflating ring_run() transport errors with CQE results cause addr.c's
io_uring test to pass without running any SQE?

addr.c seals fd before ever confirming io_uring_enter() succeeds and then
only checks EXPECT_EQ(-EPERM, ring_run_sqe(&ring, &sqe)).  In an environment
where io_uring_setup() succeeds but io_uring_enter() returns -EPERM, all
four assertions pass without exercising F_OFD_SEAL_ADDR.

> diff --git a/tools/testing/selftests/ofd_seals/sockopt.c b/tools/testing/=
selftests/ofd_seals/sockopt.c
> new file mode 100644
> index 0000000000000..3141b9bf1955f
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/sockopt.c

[ ... ]

> +#ifndef SO_DEVMEM_DONTNEED
> +#define SO_DEVMEM_DONTNEED	80
> +#endif

[ ... ]

> +	/* This one only gives back what a receive took. Not ours to refuse. */
> +	EXPECT_EQ(-1, setsockopt(fd, SOL_SOCKET, SO_DEVMEM_DONTNEED, &one, 1));
> +	EXPECT_NE(EPERM, errno);

[Severity: Low]
Is the fallback value 80 for SO_DEVMEM_DONTNEED wrong on parisc and sparc?

Those architectures define SO_DEVMEM_DONTNEED as 0x4050 and 0x0059 in their
UAPI asm/socket.h headers.  When built against libc headers that do not
define SO_DEVMEM_DONTNEED, passing 80 does not match the kernel's exemption
in do_sock_setsockopt(), so setsockopt() returns EPERM and
TEST(setsockopt_refused) fails.

[ ... ]

> +TEST(owner_stays)
> +{
> +	int fd =3D socket(AF_INET, SOCK_DGRAM, 0), path;
> +	char link[64], old[64];
> +	struct stat st;
> +
> +	ASSERT_LE(0, fd);
> +	if (fchown(fd, 1, 1))
> +		SKIP(return, "may not give a socket away: %s", strerror(errno));
> +	snprintf(link, sizeof(link), "/proc/self/fd/%d", fd);
> +	path =3D open(link, O_PATH);
> +	ASSERT_LE(0, path);
> +	snprintf(old, sizeof(old), "/proc/self/fd/%d", path);
> +	ASSERT_EQ(0, chown(old, 2, 2));

[Severity: Low]
Can probing with hardcoded fchown(fd, 1, 1) cause false failures instead of
skipping?

When running unprivileged as uid 1 / gid 1, chown_ok() allows chowning the
socket to its existing owner as a no-op, bypassing SKIP and failing at
chown(old, 2, 2) with EPERM.  Inside a user namespace where uid/gid 1 is
mapped but 2 or 3 is not, chown(old, 2, 2) or fchown(fd, -1, 3) also fails
with EINVAL instead of skipping.

[ ... ]

> +	EXPECT_EQ(1, sendmsg(sv[0], &msg, 0));
> +	memset(&u, 0, sizeof(u));
> +	msg.msg_controllen =3D sizeof(u.buf);
> +	iov.iov_base =3D &byte;
> +	EXPECT_EQ(1, recvmsg(sv[1], &msg, 0));
> +	EXPECT_EQ('c', byte);
> +	cmsg =3D CMSG_FIRSTHDR(&msg);
> +	ASSERT_NE(NULL, cmsg);
> +	EXPECT_EQ(SCM_RIGHTS, cmsg->cmsg_type);
> +	memcpy(&copy, CMSG_DATA(cmsg), sizeof(int));
> +	close(copy);

[Severity: Low]
Can failed EXPECT_EQ checks here hang the test or close fd 0?

If sendmsg() fails, execution continues into a blocking recvmsg() on the
same thread while sv[0] is still open, hanging until the harness timeout.
If recvmsg() fails, u.buf stays zeroed and msg.msg_controllen stays
unchanged, so CMSG_FIRSTHDR(&msg) is non-NULL and close(copy) closes fd 0
(and an unexpected cmsg_type likewise falls through to close()).  Using
ASSERT_EQ on sendmsg(), recvmsg(), and the cmsg checks avoids both;
control_data and addr.c's udp_connected and unix_datagram have the same
send-into-blocking-recv fallthrough.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D15
