export default {
  async fetch(request) {
    return new Response("CEN | Server Online", {
      status: 200
    });
  }
};
